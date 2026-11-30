import 'date_utils.dart';
import 'models.dart';

/// Machine-readable domain errors. The UI maps these to localized strings, so
/// the domain layer never contains user-facing text.
enum DomainErrorCode {
  amountNotPositive,
  paymentBeforeLoanStart,
  loanIsSettled,
  startDateAfterExistingPayment,
  settledDateBeforeStartDate,
  endDateBeforeStartDate,
  personNameEmpty,
  negativeRate,
}

/// Thrown when a write or computation would violate a ledger rule.
class DomainException implements Exception {
  const DomainException(this.code, this.message);

  final DomainErrorCode code;
  final String message;

  @override
  String toString() => 'DomainException($code): $message';
}

/// Every write-time and compute-time rule that protects the ledger.
///
/// These are deliberately separate from the calculator so forms can validate
/// input live (before anything is written) using the exact same predicates.
class LoanValidation {
  const LoanValidation._();

  /// A payment must be strictly positive.
  static DomainErrorCode? amountError(int amountPaise) =>
      amountPaise <= 0 ? DomainErrorCode.amountNotPositive : null;

  /// A payment cannot predate the loan, and a settled loan takes no payments
  /// until it is reopened.
  static DomainErrorCode? paymentDateError({
    required DateTime date,
    required LoanSpec loan,
  }) {
    if (dateOnlyFrom(date).isBefore(dateOnlyFrom(loan.startDate))) {
      return DomainErrorCode.paymentBeforeLoanStart;
    }
    if (loan.isSettled) {
      return DomainErrorCode.loanIsSettled;
    }
    return null;
  }

  /// Editing `loan.startDate` may never move it past an existing payment.
  static DomainErrorCode? startDateError({
    required DateTime startDate,
    required Iterable<PaymentSpec> payments,
  }) {
    final start = dateOnlyFrom(startDate);
    for (final payment in payments) {
      if (payment.isDeleted) {
        continue;
      }
      if (start.isAfter(dateOnlyFrom(payment.date))) {
        return DomainErrorCode.startDateAfterExistingPayment;
      }
    }
    return null;
  }

  /// A settlement date must not precede the loan start.
  static DomainErrorCode? settledDateError({
    required DateTime settledDate,
    required LoanSpec loan,
  }) {
    if (dateOnlyFrom(settledDate).isBefore(dateOnlyFrom(loan.startDate))) {
      return DomainErrorCode.settledDateBeforeStartDate;
    }
    return null;
  }

  /// Person names must not be blank (whitespace only counts as blank).
  static DomainErrorCode? personNameError(String name) =>
      name.trim().isEmpty ? DomainErrorCode.personNameEmpty : null;

  /// Deterministic payment ordering: `(date ASC, createdAt ASC, id ASC)`.
  ///
  /// Two payments on the same day are therefore applied in the order they were
  /// entered, which makes recalculation reproducible after an edit.
  static int comparePayments(PaymentSpec a, PaymentSpec b) {
    final byDate = dateOnlyFrom(a.date).compareTo(dateOnlyFrom(b.date));
    if (byDate != 0) {
      return byDate;
    }
    final byCreatedAt = a.createdAtMs.compareTo(b.createdAtMs);
    if (byCreatedAt != 0) {
      return byCreatedAt;
    }
    return a.id.compareTo(b.id);
  }

  /// Live payments (soft-deleted ones excluded) in deterministic order.
  static List<PaymentSpec> effectivePayments(Iterable<PaymentSpec> payments) {
    final live = payments.where((payment) => !payment.isDeleted).toList();
    live.sort(comparePayments);
    return live;
  }

  /// Throws if the loan+payments pair cannot be run through the calculator.
  ///
  /// The calculator calls this too, so an invalid state can never produce a
  /// plausible-looking but wrong balance.
  static void assertComputable(LoanSpec loan, Iterable<PaymentSpec> payments) {
    if (loan.interest.rateScaled < 0) {
      throw const DomainException(
        DomainErrorCode.negativeRate,
        'rateScaled must not be negative',
      );
    }
    if (loan.originalPrincipalPaise <= 0) {
      throw const DomainException(
        DomainErrorCode.amountNotPositive,
        'originalPrincipalPaise must be positive',
      );
    }
    for (final payment in effectivePayments(payments)) {
      final amountError = LoanValidation.amountError(payment.amountPaise);
      if (amountError != null) {
        throw DomainException(
          amountError,
          'payment ${payment.id} has a non-positive amount',
        );
      }
      final dateError = paymentBeforeStart(
        payment: payment,
        loan: loan,
      );
      if (dateError != null) {
        throw DomainException(
          dateError,
          'payment ${payment.id} is dated before the loan start date',
        );
      }
    }
  }

  /// Same rule as [paymentDateError] but without the settled check: a settled
  /// loan still has to be *recalculable* over the payments it already holds.
  static DomainErrorCode? paymentBeforeStart({
    required PaymentSpec payment,
    required LoanSpec loan,
  }) {
    if (dateOnlyFrom(payment.date).isBefore(dateOnlyFrom(loan.startDate))) {
      return DomainErrorCode.paymentBeforeLoanStart;
    }
    return null;
  }
}
