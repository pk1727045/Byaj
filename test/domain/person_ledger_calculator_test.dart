import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/loan_calculator.dart';
import 'package:byaj_book/domain/person_ledger_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  const calculator = PersonLedgerCalculator();
  test('paismal replay is chronological and follows anchor-day accrual', () {
    final loans = [
      buildLoan(id: 1, principalPaise: rs(20000), startDate: d(2014, 4, 13), rateScaled: 30000),
      buildLoan(id: 2, principalPaise: rs(10000), startDate: d(2014, 6, 29), rateScaled: 40000),
      buildLoan(id: 3, principalPaise: rs(20000), startDate: d(2017, 3, 20), rateScaled: 30000),
    ];
    final payments = [
      buildPayment(id: 2, date: d(2026, 2, 21), amountPaise: rs(10000)),
      buildPayment(id: 1, date: d(2016, 4, 7), amountPaise: rs(12000)),
    ];
    final result = calculator.compute(
      activeLoans: loans, payments: payments, asOfDate: d(2026, 12, 9),
    );
    expect(result.principalPaise, BigInt.from(rs(50000)));
    expect(result.totalInterestPaise, BigInt.from(rsp(198866, 67)));
    expect(result.totalPayablePaise, BigInt.from(rsp(248866, 67)));
    expect(result.loans.first.totalInterestPaise, BigInt.from(rs(69140)));
    expect(result.payments.map((p) => p.paymentId), [1, 2]);
    expect(result.payments.every((p) => p.principalPaidPaise == BigInt.zero), isTrue);
  });

  test('combined interest is paid before any principal, oldest first', () {
    final loans = [
      buildLoan(id: 2, principalPaise: rs(1000), startDate: d(2020, 1, 1), rateScaled: 10000),
      buildLoan(id: 1, principalPaise: rs(1000), startDate: d(2020, 1, 1), rateScaled: 10000),
    ];
    final result = calculator.compute(activeLoans: loans, payments: [
      buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: rs(15)),
    ], asOfDate: d(2020, 2, 1));
    expect(result.principalPaise, BigInt.from(rs(2000)));
    expect(result.totalInterestPaise, BigInt.from(rs(5)));
    expect(result.payments.single.allocations.map((a) => a.interestPaise).toList(),
        [BigInt.from(rs(10)), BigInt.from(rs(5))]);
  });
  test('interest-first clears both loans before principal and advances eligible cursors', () {
    final loans = [
      buildLoan(id: 1, principalPaise: rs(1000), startDate: d(2020, 1, 1), rateScaled: 10000),
      buildLoan(id: 2, principalPaise: rs(1000), startDate: d(2020, 1, 1), rateScaled: 10000),
      buildLoan(id: 3, principalPaise: rs(1000), startDate: d(2020, 3, 1), rateScaled: 10000),
    ];
    final payment = buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: rs(25));
    final result = calculator.compute(activeLoans: loans, payments: [payment], asOfDate: d(2020, 4, 1));
    expect(result.payments.single.interestPaidPaise, BigInt.from(rs(20)));
    expect(result.payments.single.principalPaidPaise, BigInt.from(rs(5)));
    expect(result.payments.single.allocations.map((a) => a.principalPaise),
      [BigInt.from(rs(5)), BigInt.zero]);
    expect(result.loans.map((l) => l.interestDueFromDate), [d(2020, 2, 1), d(2020, 2, 1), d(2020, 3, 1)]);
    final restored = calculator.compute(activeLoans: loans, payments: [], asOfDate: d(2020, 4, 1));
    expect(restored.loans.first.interestDueFromDate, d(2020, 1, 1));
  });

  test('principal overflows oldest first and excess never makes it negative', () {
    final loans = [
      buildLoan(id: 1, principalPaise: rs(100), startDate: d(2020, 1, 1), rateScaled: 0),
      buildLoan(id: 2, principalPaise: rs(50), startDate: d(2020, 1, 2), rateScaled: 0),
    ];
    final result = calculator.compute(activeLoans: loans, payments: [
      buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: rs(160)),
    ], asOfDate: d(2020, 2, 1));
    expect(result.principalPaise, BigInt.zero);
    expect(result.payments.single.overpaymentPaise, BigInt.from(rs(10)));
    expect(result.payments.single.allocations.map((a) => a.principalPaise).toList(),
        [BigInt.from(rs(100)), BigInt.from(rs(50))]);
  });
  test('one loan matches existing calculator across payment rules', () {
    final loan = buildLoan(startDate: d(2017, 1, 1));
    for (final rule in AllocationRule.values) {
      final payments = [buildPayment(id: 1, date: d(2018, 1, 1), amountPaise: rs(150000), rule: rule)];
      final previous = const LoanCalculator().compute(loan: loan, payments: payments, asOfDate: d(2019, 1, 1));
      final result = calculator.compute(activeLoans: [loan], payments: payments, asOfDate: d(2019, 1, 1));
      expect(result.principalPaise, BigInt.from(previous.principalPaise));
      expect(result.totalInterestPaise, BigInt.from(previous.totalInterestOwedPaise));
      expect(result.payments.single.overpaymentPaise, BigInt.from(previous.totalOverpaymentPaise));
    }
  });
  test('payments cannot be allocated to loans that have not started', () {
    final result = calculator.compute(activeLoans: [
      buildLoan(id: 1, principalPaise: rs(100), startDate: d(2020, 1, 1), rateScaled: 0),
      buildLoan(id: 2, principalPaise: rs(100), startDate: d(2020, 3, 1), rateScaled: 0),
    ], payments: [
      buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: rs(150)),
    ], asOfDate: d(2020, 4, 1));
    expect(result.payments.single.overpaymentPaise, BigInt.from(rs(50)));
    expect(result.loans[0].currentPrincipalPaise, BigInt.zero);
    expect(result.loans[1].currentPrincipalPaise, BigInt.from(rs(100)));
  });

  test('same-day payments are replayed by created timestamp then id', () {
    final loan = buildLoan(principalPaise: rs(100), startDate: d(2020, 1, 1), rateScaled: 0);
    final result = calculator.compute(activeLoans: [loan], payments: [
      buildPayment(id: 3, date: d(2020, 2, 1), amountPaise: rs(50), createdAtMs: 20),
      buildPayment(id: 2, date: d(2020, 2, 1), amountPaise: rs(60), createdAtMs: 10),
      buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: rs(10), createdAtMs: 10),
    ], asOfDate: d(2020, 2, 1));
    expect(result.payments.map((p) => p.paymentId), [1, 2, 3]);
    expect(result.payments.last.overpaymentPaise, BigInt.from(rs(20)));
  });

  test('interest-only and principal-only respect their allocation limits', () {
    final loan = buildLoan(principalPaise: rs(1000), startDate: d(2020, 1, 1), rateScaled: 10000);
    final interest = calculator.compute(activeLoans: [loan], payments: [
      buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: rs(15), rule: AllocationRule.interestOnly),
    ], asOfDate: d(2020, 2, 1));
    expect(interest.principalPaise, BigInt.from(rs(1000)));
    expect(interest.payments.single.overpaymentPaise, BigInt.from(rs(5)));
    final principal = calculator.compute(activeLoans: [loan], payments: [
      buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: rs(100), rule: AllocationRule.principalOnly),
    ], asOfDate: d(2020, 2, 1));
    expect(principal.principalPaise, BigInt.from(rs(900)));
    expect(principal.totalInterestPaise, BigInt.from(rs(10)));
  });

  test('settled loans participate through settlement day but not afterward', () {
    final loans = [
      buildLoan(id: 1, principalPaise: rs(100), startDate: d(2020, 1, 1),
        rateScaled: 0, status: LoanStatus.settled, settledDate: d(2020, 2, 1)),
      buildLoan(id: 2, principalPaise: rs(100), startDate: d(2020, 1, 1), rateScaled: 0),
    ];
    final result = calculator.compute(activeLoans: loans, payments: [
      buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: rs(60)),
      buildPayment(id: 2, date: d(2020, 2, 2), amountPaise: rs(50)),
    ], asOfDate: d(2020, 3, 1));
    expect(result.loans.first.currentPrincipalPaise, BigInt.from(rs(40)));
    expect(result.loans.last.currentPrincipalPaise, BigInt.from(rs(50)));
    expect(result.payments.first.allocations.first.loanId, 1);
    expect(result.payments.last.allocations.single.loanId, 2);
  });

  test('future and deleted payments do not change the as-of ledger', () {
    final loan = buildLoan(startDate: d(2020, 1, 1));
    final result = calculator.compute(activeLoans: [loan], payments: [
      buildPayment(id: 1, date: d(2021, 1, 1), amountPaise: 1),
      buildPayment(id: 2, date: d(2020, 1, 2), amountPaise: 1, isDeleted: true),
    ], asOfDate: d(2020, 2, 1));
    expect(result.payments, isEmpty);
    expect(result.principalPaise, BigInt.from(loan.originalPrincipalPaise));
  });
}
