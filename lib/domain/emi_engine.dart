import 'rational.dart';

/// Exact EMI input. Amounts are paise; [monthlyRatePct] is percent, not a
/// fraction (1.5% is Rational(3, 2)). No ledger rows are written or changed.
class EmiInput {
  const EmiInput({required this.loanAmountPaise, required this.extraAmountPaise,
    required this.monthlyRatePct, required this.tenureMonths,
    required this.firstEmiYear, required this.firstEmiMonth});
  final int loanAmountPaise;
  final int extraAmountPaise;
  final Rational monthlyRatePct;
  final int tenureMonths;
  final int firstEmiYear;
  final int firstEmiMonth;
}

class EmiMonth {
  const EmiMonth({required this.number, required this.year, required this.month,
    required this.openingPaise, required this.emiPaise, required this.principalPaise,
    required this.interestPaise, required this.closingPaise});
  final int number, year, month;
  final BigInt openingPaise, emiPaise, principalPaise, interestPaise, closingPaise;
}

class EmiYear {
  const EmiYear({required this.year, required this.monthlyRows,
    required this.principalPaise, required this.interestPaise,
    required this.emiPaise, required this.closingPaise, required this.paidPercent});
  final int year;
  final List<EmiMonth> monthlyRows;
  int get monthCount => monthlyRows.length;
  final BigInt principalPaise, interestPaise, emiPaise, closingPaise;
  final Rational paidPercent;
}

class EmiScenario {
  const EmiScenario({required this.monthlyRatePct, required this.annualNominalPct,
    required this.combinedEmiPaise, required this.deltaPaise});
  final Rational monthlyRatePct, annualNominalPct;
  final BigInt combinedEmiPaise, deltaPaise;
}

class EmiResult {
  const EmiResult({required this.loanEmiPaise, required this.extraInstalmentPaise,
    required this.combinedEmiPaise, required this.totalPrincipalPaise,
    required this.totalInterestPaise, required this.totalPayablePaise,
    required this.annualNominalPct, required this.effectiveAnnualPct,
    required this.monthlyRows, required this.yearlyRows});
  final BigInt loanEmiPaise, extraInstalmentPaise, combinedEmiPaise;
  final BigInt totalPrincipalPaise, totalInterestPaise, totalPayablePaise;
  final Rational annualNominalPct, effectiveAnnualPct;
  final List<EmiMonth> monthlyRows;
  final List<EmiYear> yearlyRows;
}

class WeightedEmiRate {
  const WeightedEmiRate({required this.principalPaise, required this.monthlyRatePct});
  final BigInt principalPaise;
  final Rational monthlyRatePct;
}

/// Principal-weighted percent, rounded half-up to three decimal places.
Rational weightedMonthlyRate(Iterable<WeightedEmiRate> loans) {
  var principal = BigInt.zero;
  var weighted = Rational.zero;
  for (final loan in loans) {
    if (loan.principalPaise.isNegative || loan.monthlyRatePct.isNegative) {
      throw ArgumentError('Principal and rate must be non-negative');
    }
    principal += loan.principalPaise;
    weighted += Rational.fromBigInt(loan.principalPaise) * loan.monthlyRatePct;
  }
  if (principal == BigInt.zero) return Rational.fromInt(2);
  final rate = weighted / Rational.fromBigInt(principal);
  return Rational((rate * Rational.fromInt(1000)).toBigIntHalfUp(), BigInt.from(1000));
}

class EmiCalculator {
  const EmiCalculator();

  static Rational _loanEmi(EmiInput input, Rational ratePct) {
    if (input.loanAmountPaise == 0) return Rational.zero;
    final principal = Rational.fromInt(input.loanAmountPaise);
    final n = Rational.fromInt(input.tenureMonths);
    if (ratePct.isZero) return principal / n;
    final r = ratePct / Rational.fromInt(100);
    final growth = (Rational.one + r).pow(input.tenureMonths);
    return principal * r * growth / (growth - Rational.one);
  }

  EmiResult compute(EmiInput input) {
    if (input.loanAmountPaise < 0 || input.extraAmountPaise < 0 ||
        input.monthlyRatePct.isNegative || input.tenureMonths < 1 ||
        input.firstEmiMonth < 1 || input.firstEmiMonth > 12 || input.firstEmiYear < 1) {
      throw ArgumentError('Invalid EMI input');
    }
    final p = Rational.fromInt(input.loanAmountPaise);
    final e = Rational.fromInt(input.extraAmountPaise);
    final count = Rational.fromInt(input.tenureMonths);
    final r = input.monthlyRatePct / Rational.fromInt(100);
    final loanEmi = _loanEmi(input, input.monthlyRatePct);
    final extraEmi = e / count;
    final totalPrincipal = BigInt.from(input.loanAmountPaise) + BigInt.from(input.extraAmountPaise);
    final totalInterest = (loanEmi * count - p).toBigIntHalfUp();
    var loanBalance = p;
    var extraBalance = e;
    var cumulativePrincipal = Rational.zero;
    var cumulativeInterest = Rational.zero;
    var roundedPrincipal = BigInt.zero;
    var roundedInterest = BigInt.zero;
    final months = <EmiMonth>[];
    for (var i = 0; i < input.tenureMonths; i++) {
      final last = i == input.tenureMonths - 1;
      final interest = loanBalance * r;
      final loanPrincipal = last ? loanBalance : loanEmi - interest;
      final extraPrincipal = last ? extraBalance : extraEmi;
      final opening = totalPrincipal - roundedPrincipal;
      cumulativePrincipal += loanPrincipal + extraPrincipal;
      cumulativeInterest += interest;
      final nextPrincipal = last ? totalPrincipal : cumulativePrincipal.toBigIntHalfUp();
      final nextInterest = last ? totalInterest : cumulativeInterest.toBigIntHalfUp();
      final principalPaid = nextPrincipal - roundedPrincipal;
      final interestPaid = nextInterest - roundedInterest;
      loanBalance -= loanPrincipal;
      extraBalance -= extraPrincipal;
      roundedPrincipal = nextPrincipal;
      roundedInterest = nextInterest;
      final offset = input.firstEmiYear * 12 + input.firstEmiMonth - 1 + i;
      months.add(EmiMonth(number: i + 1, year: offset ~/ 12, month: offset % 12 + 1,
        openingPaise: opening, emiPaise: principalPaid + interestPaid,
        principalPaise: principalPaid, interestPaise: interestPaid,
        closingPaise: totalPrincipal - roundedPrincipal));
    }
    final groups = <int, List<EmiMonth>>{};
    for (final row in months) { groups.putIfAbsent(row.year, () => []).add(row); }
    final years = <EmiYear>[];
    for (final entry in groups.entries) {
      final list = entry.value;
      final principal = list.fold(BigInt.zero, (sum, row) => sum + row.principalPaise);
      final interest = list.fold(BigInt.zero, (sum, row) => sum + row.interestPaise);
      final remaining = list.last.closingPaise;
      years.add(EmiYear(year: entry.key, monthlyRows: List.unmodifiable(list),
        principalPaise: principal, interestPaise: interest, emiPaise: principal + interest,
        closingPaise: remaining, paidPercent: totalPrincipal == BigInt.zero ? Rational.zero :
          Rational((totalPrincipal - remaining) * BigInt.from(100), totalPrincipal)));
    }
    return EmiResult(loanEmiPaise: loanEmi.toBigIntHalfUp(),
      extraInstalmentPaise: extraEmi.toBigIntHalfUp(),
      combinedEmiPaise: (loanEmi + extraEmi).toBigIntHalfUp(),
      totalPrincipalPaise: totalPrincipal, totalInterestPaise: totalInterest,
      totalPayablePaise: totalPrincipal + totalInterest,
      annualNominalPct: input.monthlyRatePct * Rational.fromInt(12),
      effectiveAnnualPct: ((Rational.one + r).pow(12) - Rational.one) * Rational.fromInt(100),
      monthlyRows: List.unmodifiable(months), yearlyRows: List.unmodifiable(years));
  }

  List<EmiScenario> compareRates(EmiInput input) {
    final base = _loanEmi(input, input.monthlyRatePct) +
        Rational.fromInt(input.extraAmountPaise) / Rational.fromInt(input.tenureMonths);
    final result = <EmiScenario>[];
    for (final offset in [-500, -250, 0, 250, 500]) {
      final rate = input.monthlyRatePct + Rational(BigInt.from(offset), BigInt.from(1000));
      if (rate.isNegative) continue;
      final rounded = Rational((rate * Rational.fromInt(1000)).toBigIntHalfUp(), BigInt.from(1000));
      final emi = _loanEmi(input, rounded) + Rational.fromInt(input.extraAmountPaise) / Rational.fromInt(input.tenureMonths);
      result.add(EmiScenario(monthlyRatePct: rounded,
        annualNominalPct: rounded * Rational.fromInt(12), combinedEmiPaise: emi.toBigIntHalfUp(),
        deltaPaise: (emi - base).toBigIntHalfUp()));
    }
    return List.unmodifiable(result);
  }
}
