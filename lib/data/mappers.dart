import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:drift/drift.dart';

import 'db/app_database.dart';

/// Mapping between Drift rows and the pure-Dart domain model.
///
/// This is the only place that knows both representations, which is what keeps
/// `lib/domain` free of Drift. Dates cross this boundary as `YYYY-MM-DD` strings
/// and enums as their wire codes, so a value that cannot be parsed fails here
/// rather than deep inside the calculator.
///
/// Compound interest has been removed from the product. Rather than deleting
/// the `interestType` / `compoundingFreq` / `compoundExemption` columns - which
/// would be a destructive migration on a ledger people already rely on - every
/// loan is mapped to SIMPLE here. That is the one choke point through which all
/// balances, statements and exports are computed, so the whole app is simple
/// interest with no stored value rewritten and nothing to migrate.

LoanSpec loanRowToSpec(LoanRow row) => LoanSpec(
      id: row.id,
      personId: row.personId,
      direction: LoanDirection.fromWire(row.direction),
      originalPrincipalPaise: row.originalPrincipalPaise,
      startDate: parseDateKey(row.startDate),
      // Always SIMPLE, whatever the row says: see the note above. The stored
      // wire codes are left untouched so an older build, or a JSON backup, can
      // still read them.
      interest: InterestSpec(
        rateScaled: row.rateScaled,
        rateMode: RateMode.fromWire(row.rateMode),
        interestType: InterestType.simple,
      ),
      rounding: RoundingMode.fromWire(row.rounding),
      status: LoanStatus.fromWire(row.status),
      settledDate: row.settledDate == null ? null : parseDateKey(row.settledDate!),
      notes: row.notes,
      isDeleted: row.isDeleted,
      createdAtMs: row.createdAtMs,
    );

PaymentSpec paymentRowToSpec(PaymentRow row) => PaymentSpec(
      id: row.id,
      loanId: row.loanId ?? 0,
      date: parseDateKey(row.date),
      amountPaise: row.amountPaise,
      allocationRule: AllocationRule.fromWire(row.allocationRule),
      note: row.note,
      isDeleted: row.isDeleted,
      createdAtMs: row.createdAtMs,
    );

LoansCompanion loanCompanionForInsert({
  required int personId,
  required LoanDirection direction,
  required int originalPrincipalPaise,
  required DateTime startDate,
  required InterestSpec interest,
  required RoundingMode rounding,
  String? notes,
  required int createdAtMs,
}) {
  return LoansCompanion.insert(
    personId: personId,
    direction: direction.wireName,
    originalPrincipalPaise: originalPrincipalPaise,
    startDate: formatDateKey(startDate),
    rateScaled: interest.rateScaled,
    rateMode: interest.rateMode.wireName,
    // New rows are written as SIMPLE; the compound columns keep their schema
    // defaults so the table never has to change shape.
    interestType: InterestType.simple.wireName,
    compoundingFreq: CompoundingFrequency.yearly.wireName,
    compoundExemption: const Value(false),
    rounding: rounding.wireName,
    status: LoanStatus.active.wireName,
    notes: Value(notes),
    createdAtMs: createdAtMs,
  );
}

PaymentsCompanion paymentCompanionForInsert({
  required int personId,
  required int? loanId,
  required DateTime date,
  required int amountPaise,
  required AllocationRule rule,
  String? note,
  required int createdAtMs,
}) {
  return PaymentsCompanion.insert(
    personId: personId,
    loanId: Value(loanId),
    date: formatDateKey(date),
    amountPaise: amountPaise,
    allocationRule: rule.wireName,
    note: Value(note),
    createdAtMs: createdAtMs,
  );
}

TransactionLogsCompanion logCompanion({
  required int timestampMs,
  required String eventDate,
  required int personId,
  required String personNameSnapshot,
  required int loanId,
  required LoanDirection direction,
  required LogType type,
  required int amountPaise,
  required int beforePrincipalPaise,
  required int beforePendingInterestPaise,
  required int afterPrincipalPaise,
  required int afterPendingInterestPaise,
  String? note,
  int? paymentId,
}) {
  return TransactionLogsCompanion.insert(
    timestampMs: timestampMs,
    eventDate: Value(eventDate),
    personId: personId,
    personNameSnapshot: personNameSnapshot,
    loanId: loanId,
    paymentId: Value(paymentId),
    direction: direction.wireName,
    type: type.wireName,
    amountPaise: amountPaise,
    beforePrincipalPaise: beforePrincipalPaise,
    beforePendingInterestPaise: beforePendingInterestPaise,
    afterPrincipalPaise: afterPrincipalPaise,
    afterPendingInterestPaise: afterPendingInterestPaise,
    note: Value(note),
  );
}
