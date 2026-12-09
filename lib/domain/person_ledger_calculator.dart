import 'date_utils.dart';
import 'enums.dart';
import 'models.dart';

/// The part of one person-level payment allocated to one loan.
class LoanPaymentAllocation {
  const LoanPaymentAllocation({
    required this.loanId,
    required this.interestPaise,
    required this.principalPaise,
  });

  final int loanId;
  final BigInt interestPaise;
  final BigInt principalPaise;
}

class PersonPaymentApplication {
  const PersonPaymentApplication({
    required this.paymentId,
    required this.interestPaidPaise,
    required this.principalPaidPaise,
    required this.overpaymentPaise,
    required this.principalAfterPaise,
    required this.pendingInterestAfterPaise,
    required this.allocations,
  });

  final int paymentId;
  final BigInt interestPaidPaise;
  final BigInt principalPaidPaise;
  final BigInt overpaymentPaise;
  final BigInt principalAfterPaise;
  final BigInt pendingInterestAfterPaise;
  final List<LoanPaymentAllocation> allocations;
}

class PersonLoanBalance {
  const PersonLoanBalance({
    required this.loanId,
    required this.currentPrincipalPaise,
    required this.pendingInterestPaise,
    required this.currentPeriodAccruedPaise,
    required this.interestDueFromDate,
  });

  final int loanId;
  final BigInt currentPrincipalPaise;
  final BigInt pendingInterestPaise;
  final BigInt currentPeriodAccruedPaise;

  /// The last eligible payment date, or the original loan start date.
  final DateTime interestDueFromDate;
  BigInt get totalInterestPaise => pendingInterestPaise + currentPeriodAccruedPaise;
  BigInt get totalPayablePaise => currentPrincipalPaise + totalInterestPaise;
}

class PersonLedgerResult {
  const PersonLedgerResult({required this.loans, required this.payments});
  final List<PersonLoanBalance> loans;
  final List<PersonPaymentApplication> payments;
  BigInt get principalPaise => loans.fold(BigInt.zero, (s, l) => s + l.currentPrincipalPaise);
  BigInt get totalInterestPaise => loans.fold(BigInt.zero, (s, l) => s + l.totalInterestPaise);
  BigInt get totalPayablePaise => principalPaise + totalInterestPaise;
}

class _LoanState {
  _LoanState(this.loan)
      : principal = BigInt.from(loan.originalPrincipalPaise),
        cursor = dateOnlyFrom(loan.startDate);
  final LoanSpec loan;
  BigInt principal;
  BigInt pending = BigInt.zero;
  DateTime cursor;

  DateTime accrualEnd(DateTime date) {
    final settled = loan.isSettled ? dateOnlyFrom(loan.settledDate!) : null;
    return settled != null && settled.isBefore(date) ? settled : date;
  }

  BigInt interestTo(DateTime date) {
    final end = accrualEnd(date);
    return end.isAfter(cursor)
        ? loan.interest.periodInterestPaise(principal, periodBetween(cursor, end))
        : BigInt.zero;
  }

  bool eligibleOn(DateTime date) =>
      !dateOnlyFrom(loan.startDate).isAfter(date) &&
      (!loan.isSettled || !date.isAfter(dateOnlyFrom(loan.settledDate!)));
}

/// Replays payments across active and settled lending loans in date order.
/// A settled loan participates through its settlement date, inclusive, and
/// accrual freezes there. Payments after [asOfDate] are excluded.
class PersonLedgerCalculator {
  const PersonLedgerCalculator();

  PersonLedgerResult compute({
    required Iterable<LoanSpec> activeLoans,
    required Iterable<PaymentSpec> payments,
    required DateTime asOfDate,
  }) {
    final end = dateOnlyFrom(asOfDate);
    final loans = activeLoans
        .where((l) => !l.isDeleted && l.isLend)
        .toList()
      ..sort((a, b) {
        final date = dateOnlyFrom(a.startDate).compareTo(dateOnlyFrom(b.startDate));
        return date != 0 ? date : a.id.compareTo(b.id);
      });
    if (loans.map((l) => l.personId).toSet().length > 1) {
      throw ArgumentError('Loans must belong to the same person');
    }
    if (loans.any((l) => l.originalPrincipalPaise < 0 || l.interest.interestType != InterestType.simple)) {
      throw ArgumentError('Loans must have non-negative principal and simple interest');
    }
    final states = loans.map(_LoanState.new).toList();
    final ordered = payments.where((p) => !p.isDeleted && !dateOnlyFrom(p.date).isAfter(end)).toList()
      ..sort((a, b) {
        final date = dateOnlyFrom(a.date).compareTo(dateOnlyFrom(b.date));
        if (date != 0) return date;
        final created = a.createdAtMs.compareTo(b.createdAtMs);
        return created != 0 ? created : a.id.compareTo(b.id);
      });
    final applications = <PersonPaymentApplication>[];
    for (final payment in ordered) {
      if (payment.amountPaise <= 0) throw ArgumentError('Payment must be positive');
      final date = dateOnlyFrom(payment.date);
      final eligible = states.where((s) => s.eligibleOn(date)).toList();
      for (final state in eligible) {
        state.pending += state.interestTo(date);
        state.cursor = date;
      }
      var remaining = BigInt.from(payment.amountPaise);
      var interest = BigInt.zero;
      var principal = BigInt.zero;
      final interestParts = <int, BigInt>{};
      final principalParts = <int, BigInt>{};
      if (payment.allocationRule != AllocationRule.principalOnly) {
        for (final state in eligible) {
          final paid = remaining < state.pending ? remaining : state.pending;
          state.pending -= paid;
          remaining -= paid;
          interest += paid;
          interestParts[state.loan.id] = paid;
        }
      }
      if (payment.allocationRule != AllocationRule.interestOnly) {
        for (final state in eligible) {
          final paid = remaining < state.principal ? remaining : state.principal;
          state.principal -= paid;
          remaining -= paid;
          principal += paid;
          principalParts[state.loan.id] = paid;
        }
      }
      applications.add(PersonPaymentApplication(
        paymentId: payment.id,
        interestPaidPaise: interest,
        principalPaidPaise: principal,
        overpaymentPaise: remaining,
        principalAfterPaise: eligible.fold(BigInt.zero, (s, l) => s + l.principal),
        pendingInterestAfterPaise: eligible.fold(BigInt.zero, (s, l) => s + l.pending),
        allocations: List.unmodifiable(eligible.map((s) => LoanPaymentAllocation(
          loanId: s.loan.id,
          interestPaise: interestParts[s.loan.id] ?? BigInt.zero,
          principalPaise: principalParts[s.loan.id] ?? BigInt.zero,
        ))),
      ));
    }
    return PersonLedgerResult(
      loans: List.unmodifiable(states.map((s) => PersonLoanBalance(
        loanId: s.loan.id,
        currentPrincipalPaise: s.principal,
        pendingInterestPaise: s.pending,
        currentPeriodAccruedPaise: s.interestTo(end),
        interestDueFromDate: s.cursor,
      ))),
      payments: List.unmodifiable(applications),
    );
  }
}
