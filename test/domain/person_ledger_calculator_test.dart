import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/loan_calculator.dart';
import 'package:byaj_book/domain/person_ledger_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  const calculator = PersonLedgerCalculator();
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
