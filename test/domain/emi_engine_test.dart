import 'package:byaj_book/domain/emi_engine.dart';
import 'package:byaj_book/domain/rational.dart';
import 'package:flutter_test/flutter_test.dart';

Rational rate(int n, [int d = 1]) => Rational(BigInt.from(n), BigInt.from(d));
EmiInput input(int loan, int extra, Rational monthly, int months) => EmiInput(
  loanAmountPaise: loan * 100, extraAmountPaise: extra * 100,
  monthlyRatePct: monthly, tenureMonths: months, firstEmiYear: 2026, firstEmiMonth: 11);

void main() {
  const calculator = EmiCalculator();
  test('reference default exact paise and effective rate', () {
    final result = calculator.compute(input(500000, 0, rate(1), 36));
    expect(result.combinedEmiPaise, BigInt.from(1660715));
    expect(result.totalInterestPaise, BigInt.from(9785758));
    expect(result.totalPayablePaise, BigInt.from(59785758));
    expect((result.effectiveAnnualPct * rate(100)).toBigIntHalfUp(), BigInt.from(1268));
    expect(result.monthlyRows.last.closingPaise, BigInt.zero);
  });
  test('extra amount is divided without interest', () {
    final result = calculator.compute(input(50000, 120000, rate(2), 12));
    expect(result.loanEmiPaise, BigInt.from(472798));
    expect(result.extraInstalmentPaise, BigInt.from(1000000));
    expect(result.combinedEmiPaise, BigInt.from(1472798));
    expect(result.totalPrincipalPaise, BigInt.from(17000000));
    expect(result.totalInterestPaise, BigInt.from(673576));
    expect(result.totalPayablePaise, BigInt.from(17673576));
    expect((result.effectiveAnnualPct * rate(100)).toBigIntHalfUp(), BigInt.from(2682));
  });
  test('zero rate and zero loan are supported', () {
    final zeroRate = calculator.compute(input(120000, 60000, rate(0), 12));
    expect(zeroRate.combinedEmiPaise, BigInt.from(1500000));
    expect(zeroRate.totalInterestPaise, BigInt.zero);
    expect(zeroRate.totalPayablePaise, BigInt.from(18000000));
    final noLoan = calculator.compute(input(0, 24000, rate(2), 12));
    expect(noLoan.loanEmiPaise, BigInt.zero);
    expect(noLoan.combinedEmiPaise, BigInt.from(200000));
    expect(noLoan.totalInterestPaise, BigInt.zero);
  });
  test('weighted rate and schedule rounding have no principal drift', () {
    expect(weightedMonthlyRate([
      WeightedEmiRate(principalPaise: BigInt.from(2000000), monthlyRatePct: rate(3)),
      WeightedEmiRate(principalPaise: BigInt.from(1000000), monthlyRatePct: rate(4)),
    ]), rate(3333, 1000));
    final result = calculator.compute(input(50001, 120001, rate(2), 37));
    expect(result.monthlyRows.fold(BigInt.zero, (s, r) => s + r.principalPaise), result.totalPrincipalPaise);
    expect(result.monthlyRows.fold(BigInt.zero, (s, r) => s + r.interestPaise), result.totalInterestPaise);
    expect(result.monthlyRows.last.closingPaise, BigInt.zero);
    expect(result.yearlyRows.fold(0, (s, y) => s + y.monthCount), 37);
    expect(result.monthlyRows[0].month, 11);
    expect(result.monthlyRows[2].year, 2027);
  });
  test('rate scenarios omit negatives and retain current rate', () {
    final scenarios = calculator.compareRates(input(10000, 100, rate(1, 4), 12));
    expect(scenarios.length, 4);
    expect(scenarios[1].monthlyRatePct, rate(1, 4));
    expect(scenarios[1].deltaPaise, BigInt.zero);
  });
}
