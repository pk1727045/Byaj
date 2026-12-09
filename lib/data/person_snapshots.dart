import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/domain/person_ledger_calculator.dart';

/// Projects one combined replay into the existing loan-detail snapshot shape.
Map<int, LoanSnapshot> personLoanSnapshots({
  required List<LoanSpec> loans,
  required List<PaymentSpec> payments,
  required DateTime asOfDate,
}) {
  final result = const PersonLedgerCalculator().compute(
      activeLoans: loans, payments: payments, asOfDate: asOfDate);
  final byPaymentId = {for (final p in payments) p.id: p};
  final snapshots = <int, LoanSnapshot>{};
  for (final loan in loans.where((l) => !l.isDeleted && l.isLend)) {
    final balance = result.loans.firstWhere((l) => l.loanId == loan.id);
    var principal = BigInt.from(loan.originalPrincipalPaise);
    var pending = BigInt.zero;
    var cursor = dateOnlyFrom(loan.startDate);
    var principalPaid = BigInt.zero;
    var interestPaid = BigInt.zero;
    final steps = <LedgerStep>[];
    final applied = <PaymentApplication>[];
    for (final application in result.payments) {
      final payment = byPaymentId[application.paymentId]!;
      final date = dateOnlyFrom(payment.date);
      if (date.isBefore(cursor) || (loan.isSettled && date.isAfter(dateOnlyFrom(loan.settledDate!)))) continue;
      final period = date.isAfter(cursor) ? periodBetween(cursor, date) : null;
      final accrued = period == null ? BigInt.zero : loan.interest.periodInterestPaise(principal, period);
      pending += accrued;
      if (period != null) {
        steps.add(LedgerStep(kind: LedgerStepKind.accrual, from: cursor, to: date,
          principalPaise: paiseToInt(principal), interestPaise: paiseToInt(accrued), period: period,
          principalAfterPaise: paiseToInt(principal), pendingInterestAfterPaise: paiseToInt(pending)));
      }
      final allocation = application.allocations.where((a) => a.loanId == loan.id).firstOrNull;
      if (allocation != null) {
        final before = principal;
        principal -= allocation.principalPaise;
        pending -= allocation.interestPaise;
        principalPaid += allocation.principalPaise;
        interestPaid += allocation.interestPaise;
        if (allocation.principalPaise != BigInt.zero || allocation.interestPaise != BigInt.zero) {
          final part = PaymentApplication(paymentId: payment.id, date: date,
            amountPaise: paiseToInt(allocation.interestPaise + allocation.principalPaise),
            allocationRule: payment.allocationRule,
            toInterestPaise: paiseToInt(allocation.interestPaise),
            toPrincipalPaise: paiseToInt(allocation.principalPaise), overpaymentPaise: 0,
            principalAfterPaise: paiseToInt(principal), pendingInterestAfterPaise: paiseToInt(pending));
          applied.add(part);
          steps.add(LedgerStep(kind: LedgerStepKind.payment, from: date, to: date,
            principalPaise: paiseToInt(before), payment: part,
            principalAfterPaise: paiseToInt(principal), pendingInterestAfterPaise: paiseToInt(pending)));
        }
      }
      cursor = date;
    }
    final requested = dateOnlyFrom(asOfDate);
    final capped = loan.isSettled && dateOnlyFrom(loan.settledDate!).isBefore(requested)
        ? dateOnlyFrom(loan.settledDate!) : requested;
    final end = capped.isBefore(dateOnlyFrom(loan.startDate))
        ? dateOnlyFrom(loan.startDate) : capped;
    final period = end.isAfter(cursor) ? periodBetween(cursor, end) : null;
    steps.add(LedgerStep(kind: LedgerStepKind.currentPeriod, from: cursor, to: end,
      principalPaise: paiseToInt(principal), interestPaise: paiseToInt(balance.currentPeriodAccruedPaise),
      period: period, principalAfterPaise: paiseToInt(principal), pendingInterestAfterPaise: paiseToInt(pending)));
    snapshots[loan.id] = LoanSnapshot(loanId: loan.id, personId: loan.personId,
      direction: loan.direction, asOfDate: end, originalPrincipalPaise: loan.originalPrincipalPaise,
      principalPaise: paiseToInt(balance.currentPrincipalPaise),
      pendingInterestPaise: paiseToInt(balance.pendingInterestPaise),
      currentPeriodInterestPaise: paiseToInt(balance.currentPeriodAccruedPaise),
      totalPrincipalPaidPaise: paiseToInt(principalPaid), totalInterestPaidPaise: paiseToInt(interestPaid),
      totalOverpaymentPaise: 0, steps: steps, paymentsApplied: applied,
      rounding: loan.rounding, isSettled: loan.isSettled, settledDate: loan.settledDate,
      elapsed: periodBetween(dateOnlyFrom(loan.startDate), end),
      interestDueFromDate: balance.interestDueFromDate);
  }
  return snapshots;
}
