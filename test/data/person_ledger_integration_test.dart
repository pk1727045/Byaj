import 'package:byaj_book/data/backup/backup_service.dart';
import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('settled and active loans share payments without double counting', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = LedgerRepository(db);
    final person = await repo.createPerson(name: 'Settlement');
    final start = DateTime.utc(2020, 1, 1);
    final today = DateTime.utc(2020, 4, 1);
    Future<LoanRow> makeLoan() => repo.createLoan(personId: person.id,
      direction: LoanDirection.lend, originalPrincipalPaise: 10000,
      startDate: start, interest: const InterestSpec(rateScaled: 10000),
      rounding: RoundingMode.none, today: today);
    final first = await makeLoan();
    final second = await makeLoan();
    await repo.addPersonPayment(personId: person.id, date: DateTime.utc(2020, 2, 1),
      amountPaise: 1500, today: today);
    await repo.settleLoan(loanId: first.id, settledDate: DateTime.utc(2020, 3, 1), today: today);
    await repo.addPersonPayment(personId: person.id, date: today, amountPaise: 5000, today: today);
    final settled = await repo.snapshotForLoan((await repo.loanById(first.id))!, today: today);
    final active = await repo.snapshotForLoan((await repo.loanById(second.id))!, today: today);
    expect(settled.principalPaise, 8700);
    expect(settled.totalInterestOwedPaise, 87);
    expect(settled.asOfDate, DateTime.utc(2020, 3, 1));
    expect(active.principalPaise, 5200);
    expect(active.totalInterestOwedPaise, 0);
    final later = await repo.snapshotForLoan((await repo.loanById(first.id))!, today: DateTime.utc(2021, 1, 1));
    expect(later.totalPayablePaise, settled.totalPayablePaise);
  });

  test('deleting a payment restores the original accrual date without changing the loan', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = LedgerRepository(db);
    final person = await repo.createPerson(name: 'Date');
    final start = DateTime.utc(2020, 1, 1);
    final today = DateTime.utc(2020, 4, 1);
    final loan = await repo.createLoan(personId: person.id, direction: LoanDirection.lend,
      originalPrincipalPaise: 10000, startDate: start,
      interest: const InterestSpec(rateScaled: 10000), rounding: RoundingMode.none, today: today);
    final id = await repo.addPersonPayment(personId: person.id, date: DateTime.utc(2020, 2, 1), amountPaise: 100, today: today);
    expect((await repo.snapshotForLoan(loan, today: today)).interestDueFromDate, DateTime.utc(2020, 2, 1));
    final log = (await db.select(db.transactionLogs).get()).singleWhere((l) => l.paymentId == id);
    await repo.deleteLog(log.id);
    expect((await repo.snapshotForLoan(loan, today: today)).interestDueFromDate, start);
    expect((await repo.loanById(loan.id))!.startDate, '2020-01-01');
  });

  test('editing a legacy loan-linked payment uses earliest person date and unlinks it', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = LedgerRepository(db);
    final person = await repo.createPerson(name: 'Legacy');
    final today = DateTime.utc(2021, 1, 1);
    Future<LoanRow> makeLoan(DateTime start) => repo.createLoan(personId: person.id,
      direction: LoanDirection.lend, originalPrincipalPaise: 10000, startDate: start,
      interest: const InterestSpec(rateScaled: 0), rounding: RoundingMode.none, today: today);
    final first = await makeLoan(DateTime.utc(2019, 1, 1));
    final second = await makeLoan(DateTime.utc(2020, 1, 1));
    final id = await repo.addPayment(loanId: second.id, date: DateTime.utc(2020, 6, 1),
      amountPaise: 2500, today: today);
    await repo.editPayment(paymentId: id, date: DateTime.utc(2019, 6, 1),
      amountPaise: 2500, rule: AllocationRule.interestFirst, today: today);
    final edited = (await repo.paymentById(id))!;
    expect(edited.personId, person.id);
    expect(edited.loanId, isNull);
    expect(edited.date, '2019-06-01');
    final firstSnapshot = await repo.snapshotForLoan(first, today: today);
    final secondSnapshot = await repo.snapshotForLoan(second, today: today);
    expect(firstSnapshot.principalPaise, 7500);
    expect(firstSnapshot.interestDueFromDate, DateTime.utc(2019, 6, 1));
    expect(secondSnapshot.interestDueFromDate, DateTime.utc(2020, 1, 1));
    expect(secondSnapshot.principalPaise, 10000);
    final logs = await db.select(db.transactionLogs).get();
    final added = logs.singleWhere((l) => l.paymentId == id && l.type == LogType.paymentAdded.wireName);
    expect(added.eventDate, '2019-06-01');
    expect(added.afterPrincipalPaise, 7500);
    await expectLater(repo.editPayment(paymentId: id, date: DateTime.utc(2018, 12, 31),
      amountPaise: 2500, rule: AllocationRule.interestFirst, today: today), throwsA(anything));
  });

  test('combined ledger, history reversal and backup round trip', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = LedgerRepository(db);
    final person = await repo.createPerson(name: 'paismal');
    final today = DateTime.utc(2026, 12, 9);
    final loans = <LoanRow>[];
    for (final item in [
      (DateTime.utc(2014, 4, 13), 2000000, 30000),
      (DateTime.utc(2014, 6, 29), 1000000, 40000),
      (DateTime.utc(2017, 3, 20), 2000000, 30000),
    ]) {
      loans.add(await repo.createLoan(personId: person.id, direction: LoanDirection.lend,
        originalPrincipalPaise: item.$2, startDate: item.$1,
        interest: InterestSpec(rateScaled: item.$3), rounding: RoundingMode.none, today: today));
    }
    await repo.addPersonPayment(personId: person.id, date: DateTime.utc(2026, 2, 21), amountPaise: 1000000, today: today);
    await repo.addPersonPayment(personId: person.id, date: DateTime.utc(2016, 4, 7), amountPaise: 1200000, today: today);
    final snapshots = <int>[];
    for (final loan in loans) {
      final snapshot = await repo.snapshotForLoan(loan, today: today);
      snapshots.add(snapshot.totalInterestOwedPaise);
    }
    expect(snapshots.reduce((a, b) => a + b), 19886667);
    final beforeLogs = await db.select(db.transactionLogs).get();
    final earlier = beforeLogs.singleWhere((l) => l.type == LogType.paymentAdded.wireName && l.eventDate == '2016-04-07');
    final later = beforeLogs.singleWhere((l) => l.type == LogType.paymentAdded.wireName && l.eventDate == '2026-02-21');
    expect(earlier.afterPrincipalPaise, 3000000);
    expect(earlier.afterPendingInterestPaise, 1082000);
    expect(later.afterPrincipalPaise, 5000000);
    expect(later.afterPendingInterestPaise, 18350667);
    final backup = await BackupService(db).createBackupJson();
    await BackupService(db).restoreFromJson(backup);
    final payments = await db.select(db.payments).get();
    expect(payments.length, 2);
    expect(payments.every((p) => p.personId == person.id && p.loanId == null), isTrue);
    final logs = await db.select(db.transactionLogs).get();
    final log = logs.firstWhere((l) => l.type == LogType.paymentAdded.wireName);
    await repo.deleteLog(log.id);
    expect((await db.select(db.payments).get()).length, 1);
    var updated = 0;
    for (final loan in loans) { updated += (await repo.snapshotForLoan(loan, today: today)).totalInterestOwedPaise; }
    expect(updated, greaterThan(19886667));
  });
}
