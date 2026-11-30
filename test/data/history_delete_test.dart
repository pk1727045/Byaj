import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// History deletion must be a history-only edit.
///
/// These tests run against a real SQLite database and the real repository, then
/// compare every row that is *not* a log - plus the derived balances - before
/// and after. If a future change ever made the delete cascade, or recomputed a
/// balance from the audit trail, the comparison below is what fails.
void main() {
  final today = DateTime.utc(2024, 1, 1);

  AppDatabase? openedDb;
  late LedgerRepository repository;
  late LoanRow loan;

  setUp(() async {
    final opened = _tryOpen();
    if (opened == null) {
      // No native sqlite on this host: say so loudly rather than pretend the
      // guarantee was checked.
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

  Future<({int persons, int loans, int payments, int logs})> counts() async {
    return (
      persons: (await openedDb!.select(openedDb!.persons).get()).length,
      loans: (await openedDb!.select(openedDb!.loans).get()).length,
      payments: (await openedDb!.select(openedDb!.payments).get()).length,
      logs: (await openedDb!.select(openedDb!.transactionLogs).get()).length,
    );
  }

  test('the ledger starts with audit rows for the loan and the payment',
      () async {
    final before = await counts();
    expect(before.persons, 1);
    expect(before.loans, 1);
    expect(before.payments, 1);
    expect(before.logs, 2, reason: 'LOAN_CREATED + PAYMENT_ADDED');
  });

  test('deleting one history entry removes only that log row', () async {
    final logs = await openedDb!.select(openedDb!.transactionLogs).get();
    final before = await counts();
    final beforeBalances = await balances();
    final victim = logs.first;

    expect(await repository.deleteLog(victim.id), 1);

    final after = await counts();
    expect(after.logs, before.logs - 1);
    expect(after.persons, before.persons);
    expect(after.loans, before.loans);
    expect(after.payments, before.payments);

    final remaining = await openedDb!.select(openedDb!.transactionLogs).get();
    expect(remaining.map((row) => row.id), isNot(contains(victim.id)));
    expect(remaining.map((row) => row.id), contains(logs.last.id));

    // Nothing the ledger is made of moved.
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

  test('deleting all history empties the table and leaves the ledger intact',
      () async {
    final before = await counts();
    final beforeBalances = await balances();
    expect(before.logs, greaterThan(0));

    expect(await repository.deleteAllLogs(), before.logs);

    final after = await counts();
    expect(after.logs, 0);
    expect(after.persons, before.persons);
    expect(after.loans, before.loans);
    expect(after.payments, before.payments);

    final afterBalances = await balances();
    expect(afterBalances.principalPaise, beforeBalances.principalPaise);
    expect(
      afterBalances.pendingInterestPaise,
      beforeBalances.pendingInterestPaise,
    );
    expect(afterBalances.totalPayablePaise, beforeBalances.totalPayablePaise);
    expect(afterBalances.totalPaidPaise, beforeBalances.totalPaidPaise);
  });

  test('a loan stays usable after its history is gone', () async {
    await repository.deleteAllLogs();

    // A new payment still accrues, allocates and re-audits normally.
    await repository.addPayment(
      loanId: loan.id,
      date: DateTime.utc(2024, 1, 1),
      amountPaise: 1000000, // ₹10,000
      today: today,
    );

    expect((await counts()).logs, 1, reason: 'the new PAYMENT_ADDED row');
    expect((await counts()).payments, 2);
    expect((await balances()).totalPaidPaise, 3000000);
  });
}

AppDatabase? _tryOpen() {
  try {
    return AppDatabase.forTesting(NativeDatabase.memory());
  } catch (_) {
    return null;
  }
}
