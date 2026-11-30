import 'dart:convert';

import 'package:byaj_book/domain/date_utils.dart';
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
        'personId': row.personId,
        'personNameSnapshot': row.personNameSnapshot,
        'loanId': row.loanId,
        'direction': row.direction,
        'type': row.type,
        'amountPaise': row.amountPaise,
        'beforePrincipalPaise': row.beforePrincipalPaise,
        'beforePendingInterestPaise': row.beforePendingInterestPaise,
        'afterPrincipalPaise': row.afterPrincipalPaise,
        'afterPendingInterestPaise': row.afterPendingInterestPaise,
        'note': row.note,
      };

  /// Builds the backup document. Soft-deleted rows are included so a restore
  /// reproduces the ledger exactly, history and all.
  Future<String> createBackupJson({DateTime? exportedAt}) async {
    final persons = await _db.select(_db.persons).get();
    final loans = await _db.select(_db.loans).get();
    final payments = await _db.select(_db.payments).get();
    final logs = (_db.select(_db.transactionLogs)
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();

    return BackupCodec.encode(
      persons: persons.map(personRecord).toList(),
      loans: loans.map(loanRecord).toList(),
      payments: payments.map(paymentRecord).toList(),
      logs: (await logs).map(logRecord).toList(),
      exportedAt: exportedAt,
    );
  }

  /// Validates without writing, so the UI can show a confirmation summary with
  /// real counts before the destructive step.
  BackupData validate(String raw) => BackupCodec.decode(raw);

  /// Replaces the entire ledger with [data]. Atomic.
  Future<void> applyRestore(BackupData data) {
    return _db.transaction(() async {
      // Children first: loans and payments reference their parents.
      await _db.delete(_db.transactionLogs).go();
      await _db.delete(_db.payments).go();
      await _db.delete(_db.loans).go();
      await _db.delete(_db.persons).go();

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
                loanId: record['loanId'] as int,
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
                personId: record['personId'] as int,
                personNameSnapshot: record['personNameSnapshot'] as String,
                loanId: record['loanId'] as int,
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
    });
  }

  /// Validates then restores in one call.
  Future<BackupData> restoreFromJson(String raw) async {
    final data = BackupCodec.decode(raw);
    await applyRestore(data);
    return data;
  }

  /// A stable filename for the exported backup.
  static String backupFileName({DateTime? at}) {
    final stamp = formatDateKey(at ?? DateTime.now());
    return 'byaj-book-backup-$stamp.json';
  }

  static int _id(Map<String, Object?> record) => record['id'] as int;

  /// Decodes bytes from the file picker as UTF-8 text.
  static String decodeBytes(List<int> bytes) => utf8.decode(bytes);
}
