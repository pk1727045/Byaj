import 'date_utils.dart';
import 'enums.dart';
import 'rational.dart';

/// Rate + interest model of a loan, independent of the loan record itself.
///
/// The rate is stored as a scaled integer (`rateScaled`) with 4 decimal places
/// and is turned into an exact [Rational] here. Nothing in this file uses
/// `double`.
class InterestSpec {
  const InterestSpec({
    required this.rateScaled,
    this.rateMode = RateMode.monthlyRupees,
    this.interestType = InterestType.simple,
    this.compoundingFreq = CompoundingFrequency.yearly,
    this.compoundExemption = false,
  }) : assert(rateScaled >= 0);

  /// Rate with 4 decimal places: `20000` == 2.0000% (or 2 rupees per 100).
  final int rateScaled;

  final RateMode rateMode;
  final InterestType interestType;
  final CompoundingFrequency compoundingFreq;

  /// When true, the leftover partial compounding period earns simple interest on
  /// the *original* period principal instead of on the compounded base.
  final bool compoundExemption;

  /// Scale for [RateMode.monthlyRupees]: `20000 / 1000000 == 0.02`.
  static const int monthlyRupeeScale = 1000000;

  /// Scale for [RateMode.annualPercent]: `100000 / 12000000 == 1/120` exactly,
  /// i.e. 10% p.a. divided by 12 with zero precision loss.
  static const int annualPercentScale = 12000000;

  /// Effective monthly rate as an exact ratio (0.02 per month == `1/50`).
  Rational get monthlyRate {
    switch (rateMode) {
      case RateMode.monthlyRupees:
        return Rational(
          BigInt.from(rateScaled),
          BigInt.from(monthlyRupeeScale),
        );
      case RateMode.annualPercent:
        return Rational(
          BigInt.from(rateScaled),
          BigInt.from(annualPercentScale),
        );
    }
  }

  InterestSpec copyWith({
    int? rateScaled,
    RateMode? rateMode,
    InterestType? interestType,
    CompoundingFrequency? compoundingFreq,
    bool? compoundExemption,
  }) {
    return InterestSpec(
      rateScaled: rateScaled ?? this.rateScaled,
      rateMode: rateMode ?? this.rateMode,
      interestType: interestType ?? this.interestType,
      compoundingFreq: compoundingFreq ?? this.compoundingFreq,
      compoundExemption: compoundExemption ?? this.compoundExemption,
    );
  }

  /// Interest for one period, exact and rounded half-up to paise exactly once.
  ///
  /// Simple:    `P * r * monthsFactor`
  /// Compound:  `P * (1 + r*k)^fullPeriods - P` for the whole compounding
  ///            periods, plus simple interest for the leftover partial period
  ///            (on the compounded base, or on `P` when [compoundExemption]).
  ///
  /// Carried pending interest is never passed in here, so it can never compound.
  BigInt periodInterestPaise(BigInt principalPaise, PeriodBetween period) {
    if (principalPaise == BigInt.zero) {
      return BigInt.zero;
    }
    if (period.isZero) {
      return BigInt.zero;
    }
    final principal = Rational.fromBigInt(principalPaise);
    final r = monthlyRate;

    if (interestType == InterestType.simple) {
      return (principal * r * period.monthsFactor).toBigIntHalfUp();
    }

    final k = compoundingFreq.monthsPerPeriod;
    final periodRate = r * Rational.fromInt(k);
    final fullPeriods = period.totalMonths ~/ k;
    final remMonths = period.totalMonths % k;
    final remMonthsFactor = Rational(
      BigInt.from(remMonths * 30 + period.leftoverDays),
      BigInt.from(30),
    );

    final growth = Rational.one + periodRate;
    final compoundedBase = principal * growth.pow(fullPeriods);
    final compoundInterest = compoundedBase - principal;

    final partialBase = compoundExemption ? principal : compoundedBase;
    final partialInterest = partialBase * r * remMonthsFactor;

    return (compoundInterest + partialInterest).toBigIntHalfUp();
  }

  /// Convenience wrapper: interest on [principalPaise] between two dates.
  ///
  /// Returns zero when the principal is zero or when the period is empty, so
  /// callers never have to special-case same-day events.
  BigInt interestBetweenPaise(
    BigInt principalPaise,
    DateTime from,
    DateTime to,
  ) {
    if (principalPaise == BigInt.zero) {
      return BigInt.zero;
    }
    final start = dateOnlyFrom(from);
    final end = dateOnlyFrom(to);
    if (!end.isAfter(start)) {
      return BigInt.zero;
    }
    return periodInterestPaise(principalPaise, periodBetween(start, end));
  }

  @override
  bool operator ==(Object other) =>
      other is InterestSpec &&
      other.rateScaled == rateScaled &&
      other.rateMode == rateMode &&
      other.interestType == interestType &&
      other.compoundingFreq == compoundingFreq &&
      other.compoundExemption == compoundExemption;

  @override
  int get hashCode => Object.hash(
        rateScaled,
        rateMode,
        interestType,
        compoundingFreq,
        compoundExemption,
      );
}
