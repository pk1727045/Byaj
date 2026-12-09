import 'date_utils.dart';
import 'enums.dart';
import 'models.dart';
import 'paise.dart';
import 'validation.dart';

/// The payment engine.
///
/// Given a loan and its payments, it replays history chronologically and derives
/// every balance from scratch. Nothing is cached on the loan row, so an edit or
/// delete of any payment automatically produces a correct new state.
///
/// Rules implemented here (see the domain spec):
///  * payments are ordered `(date ASC, createdAt ASC, id ASC)`;
///  * at each payment date, interest accrues on the *current principal only*;
///  * carried pending interest never earns interest and never merges into
///    principal;
///  * principal and pending interest are clamped at zero, and any excess is
///    flagged as an overpayment instead of going negative;
///  * a settled loan freezes accrual at its settled date.
class LoanCalculator {
  const LoanCalculator();

  /// Derives the full state of [loan] as of [asOfDate] (ignored when settled).
  LoanSnapshot compute({
    required LoanSpec loan,
    required Iterable<PaymentSpec> payments,
    required DateTime asOfDate,
  }) {
    LoanValidation.assertComputable(loan, payments);
    final ordered = LoanValidation.effectivePayments(payments);

    var principal = BigInt.from(loan.originalPrincipalPaise);
    var pendingInterest = BigInt.zero;
    var cursor = dateOnlyFrom(loan.startDate);

    // Accrual stops at the settled date for settled loans, otherwise it runs to
    // the requested date. A date before the loan start yields zero accrual.
    final accrualEnd = loan.isSettled
        ? dateOnlyFrom(loan.settledDate!)
        : dateOnlyFrom(asOfDate);
    final effectiveEnd =
        accrualEnd.isBefore(cursor) ? cursor : accrualEnd;

    final steps = <LedgerStep>[];
    final applied = <PaymentApplication>[];
    var totalPrincipalPaid = BigInt.zero;
    var totalInterestPaid = BigInt.zero;
    var totalOverpayment = BigInt.zero;

    for (final payment in ordered) {
      final paymentDate = dateOnlyFrom(payment.date);

      // 1. Accrue interest on the current principal up to the payment date.
      //    A same-day payment accrues exactly zero, so no ledger row is added.
      final period = _periodOrNull(cursor, paymentDate);
      final accrued = period == null
          ? BigInt.zero
          : loan.interest.periodInterestPaise(principal, period);
      pendingInterest += accrued;
      if (period != null) {
        steps.add(
          LedgerStep(
            kind: LedgerStepKind.accrual,
            from: cursor,
            to: paymentDate,
            principalPaise: paiseToInt(principal),
            interestPaise: paiseToInt(accrued),
            period: period,
            principalAfterPaise: paiseToInt(principal),
            pendingInterestAfterPaise: paiseToInt(pendingInterest),
          ),
        );
      }

      // 2. Apply the payment under its allocation rule.
      final principalBeforePayment = paiseToInt(principal);
      final application = _applyPayment(payment, principal, pendingInterest);
      principal = BigInt.from(application.principalAfterPaise);
      pendingInterest = BigInt.from(application.pendingInterestAfterPaise);
      totalPrincipalPaid += BigInt.from(application.toPrincipalPaise);
      totalInterestPaid += BigInt.from(application.toInterestPaise);
      totalOverpayment += BigInt.from(application.overpaymentPaise);
      applied.add(application);
      steps.add(
        LedgerStep(
          kind: LedgerStepKind.payment,
          from: paymentDate,
          to: paymentDate,
          principalPaise: principalBeforePayment,
          payment: application,
          principalAfterPaise: application.principalAfterPaise,
          pendingInterestAfterPaise: application.pendingInterestAfterPaise,
        ),
      );

      // 3. Carry the remaining pending interest forward, untouched.
      cursor = paymentDate;
    }

    // 4. Accrue the current (unfinished) period to today or the settled date.
    final currentPeriod = _periodOrNull(cursor, effectiveEnd);
    final currentAccrued = currentPeriod == null
        ? BigInt.zero
        : loan.interest.periodInterestPaise(principal, currentPeriod);
    steps.add(
      LedgerStep(
        kind: LedgerStepKind.currentPeriod,
        from: cursor,
        to: effectiveEnd,
        principalPaise: paiseToInt(principal),
        interestPaise: paiseToInt(currentAccrued),
        period: currentPeriod,
        principalAfterPaise: paiseToInt(principal),
        pendingInterestAfterPaise: paiseToInt(pendingInterest),
      ),
    );

    return LoanSnapshot(
      loanId: loan.id,
      personId: loan.personId,
      direction: loan.direction,
      asOfDate: effectiveEnd,
      originalPrincipalPaise: loan.originalPrincipalPaise,
      principalPaise: paiseToInt(principal),
      pendingInterestPaise: paiseToInt(pendingInterest),
      currentPeriodInterestPaise: paiseToInt(currentAccrued),
      totalPrincipalPaidPaise: paiseToInt(totalPrincipalPaid),
      totalInterestPaidPaise: paiseToInt(totalInterestPaid),
      totalOverpaymentPaise: paiseToInt(totalOverpayment),
      steps: steps,
      paymentsApplied: applied,
      rounding: loan.rounding,
      isSettled: loan.isSettled,
      settledDate: loan.isSettled ? loan.settledDate : null,
      elapsed: periodBetween(dateOnlyFrom(loan.startDate), effectiveEnd),
      interestDueFromDate: cursor,
    );
  }

  /// Live preview for the Add/Edit Payment form:
  /// "₹X to interest, ₹Y to principal, pending after: ₹Z".
  ///
  /// [existingPayments] is the loan's stored payments; a candidate that shares an
  /// id with one of them replaces it, so editing previews correctly too.
  static PaymentApplication previewPayment({
    required LoanSpec loan,
    required List<PaymentSpec> existingPayments,
    required PaymentSpec candidate,
  }) {
    final combined = <PaymentSpec>[
      for (final payment in existingPayments)
        if (payment.id != candidate.id) payment,
      candidate,
    ];
    final snapshot = const LoanCalculator().compute(
      loan: loan,
      payments: combined,
      asOfDate: dateOnlyFrom(candidate.date),
    );
    return snapshot.paymentsApplied
        .firstWhere((application) => application.paymentId == candidate.id);
  }

  /// The period between two date-only values, or `null` when it is empty
  /// (same-day events accrue exactly zero).
  static PeriodBetween? _periodOrNull(DateTime from, DateTime to) {
    if (!to.isAfter(from)) {
      return null;
    }
    return periodBetween(from, to);
  }

  static PaymentApplication _applyPayment(
    PaymentSpec payment,
    BigInt principal,
    BigInt pendingInterest,
  ) {
    final amount = BigInt.from(payment.amountPaise);
    var toInterest = BigInt.zero;
    var toPrincipal = BigInt.zero;
    var overpayment = BigInt.zero;
    var principalAfter = principal;
    var pendingAfter = pendingInterest;

    switch (payment.allocationRule) {
      case AllocationRule.interestFirst:
        if (amount <= pendingInterest) {
          toInterest = amount;
          pendingAfter = pendingInterest - amount;
        } else {
          toInterest = pendingInterest;
          pendingAfter = BigInt.zero;
          final leftover = amount - pendingInterest;
          if (leftover <= principal) {
            toPrincipal = leftover;
            principalAfter = principal - leftover;
          } else {
            toPrincipal = principal;
            overpayment = leftover - principal;
            principalAfter = BigInt.zero;
          }
        }
      case AllocationRule.principalOnly:
        if (amount <= principal) {
          toPrincipal = amount;
          principalAfter = principal - amount;
        } else {
          toPrincipal = principal;
          overpayment = amount - principal;
          principalAfter = BigInt.zero;
        }
      case AllocationRule.interestOnly:
        if (amount <= pendingInterest) {
          toInterest = amount;
          pendingAfter = pendingInterest - amount;
        } else {
          toInterest = pendingInterest;
          overpayment = amount - pendingInterest;
          pendingAfter = BigInt.zero;
        }
    }

    return PaymentApplication(
      paymentId: payment.id,
      date: dateOnlyFrom(payment.date),
      amountPaise: payment.amountPaise,
      allocationRule: payment.allocationRule,
      toInterestPaise: paiseToInt(toInterest),
      toPrincipalPaise: paiseToInt(toPrincipal),
      overpaymentPaise: paiseToInt(overpayment),
      principalAfterPaise: paiseToInt(principalAfter),
      pendingInterestAfterPaise: paiseToInt(pendingAfter),
    );
  }
}
