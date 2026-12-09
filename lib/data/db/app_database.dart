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

  IntColumn get personId => integer().references(Persons, #id)();

  IntColumn get loanId => integer().nullable().references(Loans, #id)();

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

  /// Calendar date of the underlying transaction (YYYY-MM-DD).
  TextColumn get eventDate => text().withDefault(const Constant(''))();

  /// Event instant in UTC milliseconds.
  IntColumn get timestampMs => integer()();

  IntColumn get personId => integer()();

  /// Name as it was at event time, so history stays readable after a rename.
  TextColumn get personNameSnapshot => text()();

  IntColumn get loanId => integer()();

  /// Nullable for records written before schema version 3.
  IntColumn get paymentId => integer().nullable()();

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

/// Calculator-tab results.
///
/// Deliberately not connected to the ledger by any foreign key: a saved
/// calculation is a scratch note about a figure the user was considering, not a
/// record of money that moved. Clearing it can therefore never touch a person,
/// a loan, a payment or the audit trail.
@DataClassName('CalculatorHistoryRow')
class CalculatorHistory extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Save instant in UTC milliseconds. Drives the newest-first ordering and
  /// the duplicate check for a double-tapped CALCULATE.
  IntColumn get createdAtMs => integer()();

  /// Paise. Integer on purpose, exactly like every other stored amount.
  IntColumn get principalPaise => integer()();

  /// Rate with 4 decimal places: `20000` == 2% or \u20B92.
  IntColumn get rateScaled => integer()();

  /// `RateMode` wire code: `MONTHLY_RUPEES` | `ANNUAL_PERCENT`.
  TextColumn get rateMode => text()();

  /// Date-only `YYYY-MM-DD`, matching the rest of the schema.
  TextColumn get givenDate => text()();

  TextColumn get returnDate => text()();

  IntColumn get durationYears => integer()();

  IntColumn get durationMonths => integer()();

  IntColumn get durationDays => integer()();

  IntColumn get interestPaise => integer()();

  IntColumn get totalPaise => integer()();
}

@DriftDatabase(
  tables: [Persons, Loans, Payments, TransactionLogs, CalculatorHistory],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Lets tests inject an in-memory executor.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) async {
          await migrator.createAll();
          await _createIndexes();
        },
        onUpgrade: (migrator, from, to) async {
          // Only additive steps. An installed database is upgraded in place, so
          // a migration here must never rewrite or drop a column that already
          // holds user data.
          if (from < 2 && to >= 2) {
            // v2 adds the calculator-tab history. Every v1 table is untouched,
            // so existing persons, loans, payments and audit rows survive
            // byte-for-byte.
            await migrator.createTable(calculatorHistory);
          }
          if (from < 3 && to >= 3) {
            await migrator.addColumn(transactionLogs, transactionLogs.paymentId);
          }
          if (from < 4 && to >= 4) {
            await migrator.addColumn(transactionLogs, transactionLogs.eventDate);
            await backfillHistoryEventDates();
          }
          if (from < 5 && to >= 5) {
            // Rebuild the table to remove the old NOT NULL loan constraint.
            // The transaction and explicit column list preserve every payment id
            // and value; the owning person is obtained from the original loan.
            await customStatement('ALTER TABLE payments RENAME TO payments_v4');
            await migrator.createTable(payments);
            await customStatement("""
              INSERT INTO payments (id, person_id, loan_id, date, amount_paise,
                allocation_rule, note, is_deleted, created_at_ms)
              SELECT p.id, l.person_id, p.loan_id, p.date, p.amount_paise,
                p.allocation_rule, p.note, p.is_deleted, p.created_at_ms
              FROM payments_v4 p JOIN loans l ON l.id = p.loan_id
            """);
            final before = await customSelect('SELECT COUNT(*) AS n FROM payments_v4').getSingle();
            final after = await customSelect('SELECT COUNT(*) AS n FROM payments').getSingle();
            if (before.read<int>('n') != after.read<int>('n')) {
              throw StateError('Cannot migrate payments with missing loans');
            }
            await customStatement('DROP TABLE payments_v4');
          }
          // Indexes are idempotent, so they are re-asserted after every upgrade
          // rather than versioned one by one.
          await _createIndexes();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Fills missing dates on migrated rows and restored legacy backups, without
  /// changing dates explicitly recorded in a newer backup.
  Future<void> backfillHistoryEventDates() async {
    await customStatement("""
      UPDATE transaction_logs SET event_date = COALESCE(
        CASE
          WHEN type IN ('LOAN_CREATED', 'LOAN_EDITED') THEN
            (SELECT start_date FROM loans WHERE id = transaction_logs.loan_id)
          WHEN type IN ('PAYMENT_ADDED', 'PAYMENT_EDITED') THEN COALESCE(
            (SELECT date FROM payments WHERE id = transaction_logs.payment_id),
            (SELECT date FROM payments WHERE loan_id = transaction_logs.loan_id
              AND amount_paise = transaction_logs.amount_paise
              ORDER BY id DESC LIMIT 1))
          WHEN type = 'LOAN_SETTLED' THEN
            (SELECT settled_date FROM loans WHERE id = transaction_logs.loan_id)
        END,
        strftime('%Y-%m-%d', timestamp_ms / 1000, 'unixepoch'),
        '1970-01-01')
      WHERE event_date = ''
    """);
  }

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
      'CREATE INDEX IF NOT EXISTS idx_payments_person_date '
      'ON payments (person_id, date)',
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
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_calculator_history_created '
      'ON calculator_history (created_at_ms)',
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
