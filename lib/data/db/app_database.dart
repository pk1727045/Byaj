/// SQLite schema for Byaj Book.
///
/// Storage conventions, chosen to make money and dates impossible to corrupt:
///  * every amount is an `INTEGER` number of **paise** — never a REAL/double;
///  * every business date (loan start, payment, settlement) is a `TEXT`
///    `YYYY-MM-DD` calendar date, so no timezone or DST shift can move a date
///    by one day;
///  * audit instants (`createdAtMs`, `timestampMs`) are `INTEGER` UTC
///    milliseconds, converted explicitly in the repository layer rather than
///    relying on Drift's local-time DateTime codec;
///  * enum values are stored as their wire strings (see `lib/domain/enums.dart`),
///    which keeps the JSON backup format and the database format identical;
///  * no derived balance is ever stored: principal, pending interest and totals
///    are recomputed from the loan and its non-deleted payments.
library;

import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DataClassName('PersonRow')
class Persons extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text().withLength(min: 1, max: 200)();

  /// Optional. Stored as typed (10 digits or with `+91`); normalized on use.
  TextColumn get phone => text().nullable()();

  TextColumn get notes => text().nullable()();

  /// Soft delete. History in [TransactionLogs] must survive a delete.
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  /// Creation instant in UTC milliseconds.
  IntColumn get createdAtMs => integer()();
}

@DataClassName('LoanRow')
class Loans extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get personId => integer().references(Persons, #id)();

  /// `LoanDirection` wire code: `LEND` | `BORROW`.
  TextColumn get direction => text()();

  /// Original principal in paise. Never mutated by payments.
  IntColumn get originalPrincipalPaise => integer()();

  /// Date-only `YYYY-MM-DD`.
  TextColumn get startDate => text()();

  /// Rate with 4 decimal places: `20000` == 2%.
  IntColumn get rateScaled => integer()();

  /// `RateMode` wire code: `MONTHLY_RUPEES` | `ANNUAL_PERCENT`.
  TextColumn get rateMode => text()();

  /// `InterestType` wire code: `SIMPLE` | `COMPOUND`.
  TextColumn get interestType => text()();

  /// `CompoundingFrequency` wire code: `YEARLY` | `HALF_YEARLY` | `QUARTERLY`
  /// | `MONTHLY`.
  TextColumn get compoundingFreq => text()();

  BoolColumn get compoundExemption =>
      boolean().withDefault(const Constant(false))();

  /// `RoundingMode` wire code: `NONE` | `RUPEE_1` | `RUPEE_10`.
  TextColumn get rounding => text()();

  /// `LoanStatus` wire code: `ACTIVE` | `SETTLED`.
  TextColumn get status => text()();

  /// Date-only `YYYY-MM-DD`. Accrual freezes here once settled.
  TextColumn get settledDate => text().nullable()();

  TextColumn get notes => text().nullable()();

  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  IntColumn get createdAtMs => integer()();
}

@DataClassName('PaymentRow')
class Payments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get loanId => integer().references(Loans, #id)();

  /// Date-only `YYYY-MM-DD`. Must be >= the loan's start date.
  TextColumn get date => text()();

  /// Paise, always > 0 (enforced by `LoanValidation`).
  IntColumn get amountPaise => integer()();

  /// `AllocationRule` wire code: `INTEREST_FIRST` | `PRINCIPAL_ONLY`
  /// | `INTEREST_ONLY`.
  TextColumn get allocationRule => text()();

  TextColumn get note => text().nullable()();

  /// Soft delete, so `PAYMENT_DELETED` audit rows stay meaningful and the
  /// recalculated ledger stays reproducible.
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  /// Creation instant in UTC milliseconds. Breaks ties between payments made on
  /// the same date, which makes recalculation deterministic.
  IntColumn get createdAtMs => integer()();
}

/// Append-only audit trail. Never updated, never deleted, and deliberately free
/// of foreign keys: deleting (soft-deleting) a person or loan must not remove
/// the history of what happened.
@DataClassName('TransactionLogRow')
class TransactionLogs extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Event instant in UTC milliseconds.
  IntColumn get timestampMs => integer()();

  IntColumn get personId => integer()();

  /// Name as it was at event time, so history stays readable after a rename.
  TextColumn get personNameSnapshot => text()();

  IntColumn get loanId => integer()();

  /// `LoanDirection` wire code.
  TextColumn get direction => text()();

  /// `LogType` wire code.
  TextColumn get type => text()();

  /// Event amount in paise (payment amount, principal, ...).
  IntColumn get amountPaise => integer()();

  IntColumn get beforePrincipalPaise => integer()();

  IntColumn get beforePendingInterestPaise => integer()();

  IntColumn get afterPrincipalPaise => integer()();

  IntColumn get afterPendingInterestPaise => integer()();

  TextColumn get note => text().nullable()();
}

@DriftDatabase(tables: [Persons, Loans, Payments, TransactionLogs])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Lets tests inject an in-memory executor.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) async {
          await migrator.createAll();
          await _createIndexes();
        },
        onUpgrade: (migrator, from, to) async {
          // Version 1 is the initial schema; upgrades land here.
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Indexes for the queries the app actually runs: the ledger by person, the
  /// payments of a loan, and the history feed ordered newest first.
  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_loans_person_id ON loans (person_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_loans_status ON loans (status)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_payments_loan_id_date '
      'ON payments (loan_id, date)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_logs_timestamp '
      'ON transaction_logs (timestamp_ms)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_logs_person_id '
      'ON transaction_logs (person_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_logs_type '
      'ON transaction_logs (type)',
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'byaj_book.sqlite'));
    // Background isolate: keeps the UI at 60fps while the ledger recalculates.
    return NativeDatabase.createInBackground(file);
  });
}
