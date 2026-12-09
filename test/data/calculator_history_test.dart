import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:drift/drift.dart' show Migrator;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Calculator history is a scratch pad, never part of the ledger.
///
/// Every test here drives a real SQLite database through the real repository,
/// then compares the ledger tables and the derived balances before and after.
/// That comparison is the point: it is what would fail if saving, deleting or
/// clearing a calculation ever touched a person, loan, payment or balance.
void main() {
  final today = DateTime.utc(2024, 1, 1);

  AppDatabase? openedDb;
  late LedgerRepository repository;
  late LoanRow loan;

  setUp(() async {
    final opened = _tryOpen();
    if (opened == null) {
      markTestSkipped('libsqlite3 is not available on this host');
      return;
    }
    openedDb = opened;
    repository = LedgerRepository(opened);
    final person = await repository.createPerson(name: 'Ramesh Yadav');
    loan = await repository.createLoan(
      personId: person.id,
      direction: LoanDirection.lend,
      originalPrincipalPaise: 50000000, // ₹5,00,000
      startDate: DateTime.utc(2023, 1, 1),
      interest: const InterestSpec(rateScaled: 20000), // ₹2 per 100 per month
      rounding: RoundingMode.none,
      today: today,
    );
    await repository.addPayment(
      loanId: loan.id,
      date: DateTime.utc(2023, 6, 1),
      amountPaise: 2000000, // ₹20,000
      today: today,
    );
  });

  tearDown(() async {
    await openedDb?.close();
  });

  Future<LoanSnapshot> balances() =>
      repository.snapshotForLoan(loan, today: today);

  Future<({int persons, int loans, int payments, int logs, int calcs})>
      counts() async {
    final db = openedDb!;
    return (
      persons: (await db.select(db.persons).get()).length,
      loans: (await db.select(db.loans).get()).length,
      payments: (await db.select(db.payments).get()).length,
      logs: (await db.select(db.transactionLogs).get()).length,
      calcs: (await db.select(db.calculatorHistory).get()).length,
    );
  }

  /// One calculation, with every field spelled out so a regression in any of
  /// them shows up as a mismatch rather than a silently different row.
  Future<int> save({
    int principalPaise = 12000000, // ₹1,20,000
    int rateScaled = 20000,
    DateTime? given,
    DateTime? returned,
    int durationYears = 1,
    int durationMonths = 0,
    int durationDays = 0,
    int interestPaise = 2880000, // ₹28,800
    int totalPaise = 14880000, // ₹1,48,800
    DateTime? now,
  }) {
    return repository.saveCalculation(
      principalPaise: principalPaise,
      rateScaled: rateScaled,
      rateMode: RateMode.monthlyRupees,
      givenDate: given ?? DateTime.utc(2023, 1, 1),
      returnDate: returned ?? DateTime.utc(2024, 1, 1),
      durationYears: durationYears,
      durationMonths: durationMonths,
      durationDays: durationDays,
      interestPaise: interestPaise,
      totalPaise: totalPaise,
      now: now,
    );
  }

  group('recording', () {
    test('a calculation is stored exactly as it was computed', () async {
      final id = await save(now: DateTime.utc(2024, 1, 2, 9, 30));

      final rows = await openedDb!.select(openedDb!.calculatorHistory).get();
      expect(rows, hasLength(1));
      final row = rows.single;
      expect(row.id, id);
      expect(row.principalPaise, 12000000);
      expect(row.rateScaled, 20000);
      expect(row.rateMode, 'MONTHLY_RUPEES');
      expect(row.givenDate, '2023-01-01');
      expect(row.returnDate, '2024-01-01');
      expect(row.durationYears, 1);
      expect(row.durationMonths, 0);
      expect(row.durationDays, 0);
      expect(row.interestPaise, 2880000);
      expect(row.totalPaise, 14880000);
      expect(
        row.createdAtMs,
        DateTime.utc(2024, 1, 2, 9, 30).millisecondsSinceEpoch,
      );
    });

    test('a double-tapped CALCULATE does not write a second row', () async {
      final first = await save(now: DateTime.utc(2024, 1, 2, 9, 30));
      final second = await save(now: DateTime.utc(2024, 1, 2, 9, 30, 1));

      expect(second, first, reason: 'the newest row is returned, not a new one');
      expect((await counts()).calcs, 1);
    });

    test('a different calculation is kept alongside the first', () async {
      final first = await save(now: DateTime.utc(2024, 1, 2));
      final other = await save(
        principalPaise: 50000000,
        interestPaise: 12000000,
        totalPaise: 62000000,
        now: DateTime.utc(2024, 1, 3),
      );

      final rows = await openedDb!.select(openedDb!.calculatorHistory).get();
      expect(rows, hasLength(2));
      expect(other, isNot(first));
    });

    test('the list the screen shows is newest first', () async {
      await save(principalPaise: 1000000, now: DateTime.utc(2024, 1, 2));
      await save(principalPaise: 2000000, now: DateTime.utc(2024, 1, 5));
      await save(principalPaise: 3000000, now: DateTime.utc(2024, 1, 9));

      // Ask the repository, not the table: the newest-first ordering is a
      // property of `watchCalculatorHistory`, which is what the history screen
      // renders. A bare `select()` comes back in rowid order and would have
      // passed for the wrong reason.
      final rows = await repository.watchCalculatorHistory().first;
      expect(
        rows.map((row) => row.principalPaise),
        [3000000, 2000000, 1000000],
      );
    });

    test('two calculations saved in the same millisecond still order by id',
        () async {
      final moment = DateTime.utc(2024, 1, 2, 8);
      await save(principalPaise: 1000000, now: moment);
      await save(principalPaise: 2000000, now: moment);

      final rows = await repository.watchCalculatorHistory().first;
      expect(rows.map((row) => row.principalPaise), [2000000, 1000000]);
    });

    test('recording writes no audit row', () async {
      final before = await counts();
      await save();
      final after = await counts();

      expect(after.logs, before.logs, reason: 'a scratch note is not an event');
    });
  });

  group('deleting', () {
    test('deleting one calculation leaves the ledger untouched', () async {
      final victim = await save(now: DateTime.utc(2024, 1, 2));
      await save(principalPaise: 9000000, now: DateTime.utc(2024, 1, 4));
      final before = await counts();
      final beforeBalances = await balances();

      expect(await repository.deleteCalculation(victim), 1);

      final after = await counts();
      expect(after.calcs, before.calcs - 1);
      expect(after.persons, before.persons);
      expect(after.loans, before.loans);
      expect(after.payments, before.payments);
      expect(after.logs, before.logs);

      final remaining =
          await openedDb!.select(openedDb!.calculatorHistory).get();
      expect(remaining.map((row) => row.id), isNot(contains(victim)));

      final afterBalances = await balances();
      expect(afterBalances.principalPaise, beforeBalances.principalPaise);
      expect(
        afterBalances.pendingInterestPaise,
        beforeBalances.pendingInterestPaise,
      );
      expect(afterBalances.totalPayablePaise, beforeBalances.totalPayablePaise);
      expect(afterBalances.totalPaidPaise, beforeBalances.totalPaidPaise);
      expect(
        afterBalances.totalInterestOwedPaise,
        beforeBalances.totalInterestOwedPaise,
      );
    });

    test('deleting all calculations leaves the ledger untouched', () async {
      await save(now: DateTime.utc(2024, 1, 2));
      await save(principalPaise: 9000000, now: DateTime.utc(2024, 1, 4));
      final before = await counts();
      final beforeBalances = await balances();
      expect(before.calcs, 2);

      expect(await repository.deleteAllCalculations(), 2);

      final after = await counts();
      expect(after.calcs, 0);
      expect(after.persons, before.persons);
      expect(after.loans, before.loans);
      expect(after.payments, before.payments);
      expect(after.logs, before.logs);

      final afterBalances = await balances();
      expect(afterBalances.principalPaise, beforeBalances.principalPaise);
      expect(afterBalances.totalPayablePaise, beforeBalances.totalPayablePaise);
      expect(afterBalances.totalPaidPaise, beforeBalances.totalPaidPaise);
    });

    test('the ledger still works after the calculator history is cleared',
        () async {
      await save();
      await repository.deleteAllCalculations();

      await repository.addPayment(
        loanId: loan.id,
        date: DateTime.utc(2024, 1, 1),
        amountPaise: 1000000, // ₹10,000
        today: today,
      );

      expect((await counts()).payments, 2);
      expect((await counts()).logs, 3, reason: 'the new PAYMENT_ADDED row');
      expect((await balances()).totalPaidPaise, 3000000);
    });
  });

  group('migration', () {
    test('the schema is at version 4', () {
      expect(openedDb!.schemaVersion, 4);
    });

    test('upgrading v2 adds payment links without losing ledger rows', () async {
      final db = openedDb!;
      final before = await counts();
      await db.customStatement('ALTER TABLE transaction_logs DROP COLUMN payment_id');
      await db.migration.onUpgrade(Migrator(db), 2, 3);
      final logs = await db.select(db.transactionLogs).get();
      expect(logs.length, before.logs);
      expect(logs.every((log) => log.paymentId == null), isTrue);
      expect((await counts()).payments, before.payments);
    });

    test('upgrading from v1 creates the calculator history table', () async {
      final db = openedDb!;
      // Take the v2 table away so the database looks like a v1 install, then
      // run the real upgrade step and see whether the table comes back.
      await db.customStatement('DROP TABLE ${db.calculatorHistory.actualTableName}');
      await expectLater(
        db.select(db.calculatorHistory).get(),
        throwsA(anything),
        reason: 'the table really is gone before the upgrade runs',
      );

      await db.migration.onUpgrade(Migrator(db), 1, 2);

      expect(await db.select(db.calculatorHistory).get(), isEmpty);
    });

    test('upgrading from v1 keeps every existing ledger row', () async {
      final db = openedDb!;
      final before = await counts();
      final beforeBalances = await balances();

      await db.customStatement('DROP TABLE ${db.calculatorHistory.actualTableName}');
      await db.migration.onUpgrade(Migrator(db), 1, 2);

      final after = await counts();
      expect(after.persons, before.persons);
      expect(after.loans, before.loans);
      expect(after.payments, before.payments);
      expect(after.logs, before.logs);
      expect(after.calcs, 0);

      final afterBalances = await balances();
      expect(afterBalances.principalPaise, beforeBalances.principalPaise);
      expect(afterBalances.totalPayablePaise, beforeBalances.totalPayablePaise);
      expect(afterBalances.totalPaidPaise, beforeBalances.totalPaidPaise);
    });
  });
}

AppDatabase? _tryOpen() {
  try {
    return AppDatabase.forTesting(NativeDatabase.memory());
  } catch (_) {
    return null;
  }
}
