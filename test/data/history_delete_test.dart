import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// History reversals update the underlying ledger atomically.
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

  test('deleting a linked payment recalculates the loan', () async {
    final logs = await openedDb!.select(openedDb!.transactionLogs).get();
    final paymentLog = logs.singleWhere((log) => log.type == LogType.paymentAdded.wireName);
    expect(paymentLog.paymentId, isNotNull);
    final before = await balances();
    await repository.deleteLog(paymentLog.id);
    final after = await balances();
    expect((await counts()).payments, 0);
    expect(after.totalPaidPaise, 0);
    expect(after.totalPayablePaise, greaterThan(before.totalPayablePaise));
  });

  test('legacy payment can be matched safely by creation time', () async {
    final logs = await openedDb!.select(openedDb!.transactionLogs).get();
    final log = logs.singleWhere((log) => log.type == LogType.paymentAdded.wireName);
    await openedDb!.customStatement('UPDATE transaction_logs SET payment_id = NULL WHERE id = ?', [log.id]);
    await repository.deleteLog(log.id);
    expect((await counts()).payments, 0);
    expect((await balances()).totalPaidPaise, 0);
  });

  test('ambiguous legacy matching fails without modifying data', () async {
    await repository.addPayment(loanId: loan.id, date: DateTime.utc(2023, 7, 1),
        amountPaise: 2000000, today: today);
    final logs = await openedDb!.select(openedDb!.transactionLogs).get();
    final log = logs.firstWhere((row) => row.type == LogType.paymentAdded.wireName);
    await openedDb!.customStatement('UPDATE transaction_logs SET payment_id = NULL WHERE id = ?', [log.id]);
    await openedDb!.customStatement('UPDATE payments SET created_at_ms = ? WHERE loan_id = ?', [log.timestampMs, loan.id]);
    await expectLater(repository.deleteLog(log.id), throwsStateError);
    expect((await counts()).payments, 2);
    expect((await counts()).logs, 3);
  });

  test('editing payment preserves its exact id on the edit history entry', () async {
    final payment = (await repository.paymentsForLoan(loan.id)).single;
    await repository.editPayment(paymentId: payment.id, date: DateTime.utc(2023, 6, 1),
        amountPaise: 1500000, rule: AllocationRule.interestFirst, today: today);
    final logs = await openedDb!.select(openedDb!.transactionLogs).get();
    expect(logs.singleWhere((row) => row.type == LogType.paymentEdited.wireName).paymentId, payment.id);
    expect(logs.singleWhere((row) => row.type == LogType.paymentAdded.wireName).paymentId, payment.id);
  });

  test('deleting a loan marks its payments deleted', () async {
    await repository.deleteLoan(loanId: loan.id, today: today);
    expect((await repository.loanById(loan.id))!.isDeleted, isTrue);
    expect((await repository.paymentsForLoan(loan.id)).single.isDeleted, isTrue);
  });

  test('loan-created deletion removes its payments and history', () async {
    final log = (await openedDb!.select(openedDb!.transactionLogs).get())
        .singleWhere((log) => log.type == LogType.loanCreated.wireName);
    await repository.deleteLog(log.id);
    expect((await repository.loanById(loan.id))!.isDeleted, isTrue);
    expect((await counts()).payments, 0);
    expect((await counts()).logs, 0);
  });

  test('deleting settlement reopens the loan', () async {
    await repository.settleLoan(loanId: loan.id, settledDate: today, today: today);
    final log = (await openedDb!.select(openedDb!.transactionLogs).get())
        .singleWhere((log) => log.type == LogType.loanSettled.wireName);
    await repository.deleteLog(log.id);
    final reopened = (await repository.loanById(loan.id))!;
    expect(reopened.status, LoanStatus.active.wireName);
    expect(reopened.settledDate, isNull);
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
