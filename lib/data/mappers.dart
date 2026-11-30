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

LoanSpec loanRowToSpec(LoanRow row) => LoanSpec(
      id: row.id,
      personId: row.personId,
      direction: LoanDirection.fromWire(row.direction),
      originalPrincipalPaise: row.originalPrincipalPaise,
      startDate: parseDateKey(row.startDate),
      interest: InterestSpec(
        rateScaled: row.rateScaled,
        rateMode: RateMode.fromWire(row.rateMode),
        interestType: InterestType.fromWire(row.interestType),
        compoundingFreq: CompoundingFrequency.fromWire(row.compoundingFreq),
        compoundExemption: row.compoundExemption,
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
      loanId: row.loanId,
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
    interestType: interest.interestType.wireName,
    compoundingFreq: interest.compoundingFreq.wireName,
    compoundExemption: Value(interest.compoundExemption),
    rounding: rounding.wireName,
    status: LoanStatus.active.wireName,
    notes: Value(notes),
    createdAtMs: createdAtMs,
  );
}

PaymentsCompanion paymentCompanionForInsert({
  required int loanId,
  required DateTime date,
  required int amountPaise,
  required AllocationRule rule,
  String? note,
  required int createdAtMs,
}) {
  return PaymentsCompanion.insert(
    loanId: loanId,
    date: formatDateKey(date),
    amountPaise: amountPaise,
    allocationRule: rule.wireName,
    note: Value(note),
    createdAtMs: createdAtMs,
  );
}

TransactionLogsCompanion logCompanion({
  required int timestampMs,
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
}) {
  return TransactionLogsCompanion.insert(
    timestampMs: timestampMs,
    personId: personId,
    personNameSnapshot: personNameSnapshot,
    loanId: loanId,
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
