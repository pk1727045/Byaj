import 'package:byaj_book/data/backup/backup_service.dart';
import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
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
