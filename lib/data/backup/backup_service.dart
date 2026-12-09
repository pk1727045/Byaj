import 'dart:convert';

import 'package:drift/drift.dart';

import '../db/app_database.dart';
import 'backup_codec.dart';

/// Reads and writes the whole-ledger JSON backup.
///
/// Restore is all-or-nothing: validation runs to completion on the untrusted
/// text *before* the database is touched, and the swap itself happens inside a
/// single Drift transaction, so a failure partway leaves the existing ledger
/// exactly as it was.
class BackupService {
  BackupService(this._db);

  final AppDatabase _db;

  static Map<String, Object?> personRecord(PersonRow row) => {
        'id': row.id,
        'name': row.name,
        'phone': row.phone,
        'notes': row.notes,
        'isDeleted': row.isDeleted,
        'createdAtMs': row.createdAtMs,
      };

  static Map<String, Object?> loanRecord(LoanRow row) => {
        'id': row.id,
        'personId': row.personId,
        'direction': row.direction,
        'originalPrincipalPaise': row.originalPrincipalPaise,
        'startDate': row.startDate,
        'rateScaled': row.rateScaled,
        'rateMode': row.rateMode,
        'interestType': row.interestType,
        'compoundingFreq': row.compoundingFreq,
        'compoundExemption': row.compoundExemption,
        'rounding': row.rounding,
        'status': row.status,
        'settledDate': row.settledDate,
        'notes': row.notes,
        'isDeleted': row.isDeleted,
        'createdAtMs': row.createdAtMs,
      };

  static Map<String, Object?> paymentRecord(PaymentRow row) => {
        'id': row.id,
        'loanId': row.loanId,
        'personId': row.personId,
        'date': row.date,
        'amountPaise': row.amountPaise,
        'allocationRule': row.allocationRule,
        'note': row.note,
        'isDeleted': row.isDeleted,
        'createdAtMs': row.createdAtMs,
      };

  static Map<String, Object?> logRecord(TransactionLogRow row) => {
        'id': row.id,
        'timestampMs': row.timestampMs,
        'eventDate': row.eventDate,
        'personId': row.personId,
        'personNameSnapshot': row.personNameSnapshot,
        'loanId': row.loanId,
        'paymentId': row.paymentId,
        'direction': row.direction,
        'type': row.type,
        'amountPaise': row.amountPaise,
        'beforePrincipalPaise': row.beforePrincipalPaise,
        'beforePendingInterestPaise': row.beforePendingInterestPaise,
        'afterPrincipalPaise': row.afterPrincipalPaise,
        'afterPendingInterestPaise': row.afterPendingInterestPaise,
        'note': row.note,
      };

  static Map<String, Object?> calculationRecord(CalculatorHistoryRow row) => {
        'id': row.id,
        'createdAtMs': row.createdAtMs,
        'principalPaise': row.principalPaise,
        'rateScaled': row.rateScaled,
        'rateMode': row.rateMode,
        'givenDate': row.givenDate,
        'returnDate': row.returnDate,
        'durationYears': row.durationYears,
        'durationMonths': row.durationMonths,
        'durationDays': row.durationDays,
        'interestPaise': row.interestPaise,
        'totalPaise': row.totalPaise,
      };

  /// Builds the backup document. Soft-deleted rows are included so a restore
  /// reproduces the ledger exactly, history and all.
  ///
  /// [settings] is filtered through [BackupCodec.exportableSettings], so passing
  /// the full settings document is safe: the PIN and the biometric flag are not
  /// in the allow-list and never reach the file.
  Future<String> createBackupJson({
    DateTime? exportedAt,
    Map<String, Object?>? settings,
    String? appVersion,
  }) async {
    final persons = await _db.select(_db.persons).get();
    final loans = await _db.select(_db.loans).get();
    final payments = await _db.select(_db.payments).get();
    final logs = (_db.select(_db.transactionLogs)
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
    final calculations = (_db.select(_db.calculatorHistory)
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();

    return BackupCodec.encode(
      persons: persons.map(personRecord).toList(),
      loans: loans.map(loanRecord).toList(),
      payments: payments.map(paymentRecord).toList(),
      logs: (await logs).map(logRecord).toList(),
      calculatorHistory: (await calculations).map(calculationRecord).toList(),
      settings: settings,
      exportedAt: exportedAt,
      appVersion: appVersion,
    );
  }

  /// Validates without writing, so the UI can show a confirmation summary with
  /// real counts before the destructive step.
  BackupData validate(String raw) => BackupCodec.decode(raw);

  /// Replaces the entire ledger with [data]. Atomic.
  Future<void> applyRestore(BackupData data) {
    return _db.transaction(() async {
      // Children first: loans and payments reference their parents.
      // Calculator history has no foreign keys, so its position in this order
      // is irrelevant - it is cleared here only because a restore replaces the
      // whole device state, and leaving the previous owner's calculations
      // behind would be the one part of the file that silently did not restore.
      await _db.delete(_db.transactionLogs).go();
      await _db.delete(_db.payments).go();
      await _db.delete(_db.loans).go();
      await _db.delete(_db.persons).go();
      await _db.delete(_db.calculatorHistory).go();

      for (final record in data.persons) {
        await _db.into(_db.persons).insert(
              PersonsCompanion.insert(
                id: Value(_id(record)),
                name: record['name'] as String,
                phone: Value(record['phone'] as String?),
                notes: Value(record['notes'] as String?),
                isDeleted: Value(record['isDeleted'] as bool),
                createdAtMs: record['createdAtMs'] as int,
              ),
            );
      }

      for (final record in data.loans) {
        await _db.into(_db.loans).insert(
              LoansCompanion.insert(
                id: Value(_id(record)),
                personId: record['personId'] as int,
                direction: record['direction'] as String,
                originalPrincipalPaise: record['originalPrincipalPaise'] as int,
                startDate: record['startDate'] as String,
                rateScaled: record['rateScaled'] as int,
                rateMode: record['rateMode'] as String,
                interestType: record['interestType'] as String,
                compoundingFreq: record['compoundingFreq'] as String,
                compoundExemption: Value(record['compoundExemption'] as bool),
                rounding: record['rounding'] as String,
                status: record['status'] as String,
                settledDate: Value(record['settledDate'] as String?),
                notes: Value(record['notes'] as String?),
                isDeleted: Value(record['isDeleted'] as bool),
                createdAtMs: record['createdAtMs'] as int,
              ),
            );
      }

      for (final record in data.payments) {
        await _db.into(_db.payments).insert(
              PaymentsCompanion.insert(
                id: Value(_id(record)),
                personId: record['personId'] as int,
                loanId: Value(record['loanId'] as int?),
                date: record['date'] as String,
                amountPaise: record['amountPaise'] as int,
                allocationRule: record['allocationRule'] as String,
                note: Value(record['note'] as String?),
                isDeleted: Value(record['isDeleted'] as bool),
                createdAtMs: record['createdAtMs'] as int,
              ),
            );
      }

      for (final record in data.logs) {
        await _db.into(_db.transactionLogs).insert(
              TransactionLogsCompanion.insert(
                id: Value(_id(record)),
                timestampMs: record['timestampMs'] as int,
                eventDate: Value(record['eventDate'] as String? ?? ''),
                personId: record['personId'] as int,
                personNameSnapshot: record['personNameSnapshot'] as String,
                loanId: record['loanId'] as int,
                paymentId: Value(record['paymentId'] as int?),
                direction: record['direction'] as String,
                type: record['type'] as String,
                amountPaise: record['amountPaise'] as int,
                beforePrincipalPaise: record['beforePrincipalPaise'] as int,
                beforePendingInterestPaise:
                    record['beforePendingInterestPaise'] as int,
                afterPrincipalPaise: record['afterPrincipalPaise'] as int,
                afterPendingInterestPaise:
                    record['afterPendingInterestPaise'] as int,
                note: Value(record['note'] as String?),
              ),
            );
      }

      await _db.backfillHistoryEventDates();

      for (final record in data.calculatorHistory) {
        await _db.into(_db.calculatorHistory).insert(
              CalculatorHistoryCompanion.insert(
                id: Value(_id(record)),
                createdAtMs: record['createdAtMs'] as int,
                principalPaise: record['principalPaise'] as int,
                rateScaled: record['rateScaled'] as int,
                rateMode: record['rateMode'] as String,
                givenDate: record['givenDate'] as String,
                returnDate: record['returnDate'] as String,
                durationYears: record['durationYears'] as int,
                durationMonths: record['durationMonths'] as int,
                durationDays: record['durationDays'] as int,
                interestPaise: record['interestPaise'] as int,
                totalPaise: record['totalPaise'] as int,
              ),
            );
      }
    });
  }

  /// Validates then restores in one call.
  Future<BackupData> restoreFromJson(String raw) async {
    final data = BackupCodec.decode(raw);
    await applyRestore(data);
    return data;
  }

  /// A stable filename for the exported backup:
  /// `byaj_book_backup_20261130_142530.json`.
  ///
  /// Seconds are in the stamp because a user fixing a bad export exports again
  /// minutes later, and two files with the same name in Downloads is how a
  /// restore silently picks the wrong one.
  static String backupFileName({DateTime? at}) {
    final moment = at ?? DateTime.now();
    String two(int value) => value.toString().padLeft(2, '0');
    final stamp = '${moment.year}${two(moment.month)}${two(moment.day)}'
        '_${two(moment.hour)}${two(moment.minute)}${two(moment.second)}';
    return 'byaj_book_backup_$stamp.json';
  }

  static int _id(Map<String, Object?> record) => record['id'] as int;

  /// Decodes bytes from the file picker as UTF-8 text.
  static String decodeBytes(List<int> bytes) => utf8.decode(bytes);
}
