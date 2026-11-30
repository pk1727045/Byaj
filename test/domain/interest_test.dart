import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/rational.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

/// Interest engine tests.
///
/// The numbered cases map directly to the acceptance criteria:
/// A/B through the calculator, C and D on the engine itself.
void main() {
  const twoPercentMonthly = InterestSpec(rateScaled: 20000);

  group('Test C: simple interest over a partial month', () {
    test('₹5,00,000 at 2%/month, 01-Jan-2017 -> 16-Jan-2017 is ₹5,000', () {
      final interest = twoPercentMonthly.interestBetweenPaise(
        BigInt.from(rs(500000)),
        d(2017, 1, 1),
        d(2017, 1, 16),
      );
      // 0 months + 15 days == 0.5 month -> 500000 * 0.02 * 0.5 = ₹5,000.
      expect(interest, BigInt.from(rs(5000)));
    });

    test('same-day accrual is exactly zero', () {
      final interest = twoPercentMonthly.interestBetweenPaise(
        BigInt.from(rs(500000)),
        d(2017, 1, 1),
        d(2017, 1, 1),
      );
      expect(interest, BigInt.zero);
    });

    test('zero principal accrues nothing', () {
      final interest = twoPercentMonthly.interestBetweenPaise(
        BigInt.zero,
        d(2017, 1, 1),
        d(2018, 1, 1),
      );
      expect(interest, BigInt.zero);
    });
  });

  group('Test A/B baseline: simple interest over whole years', () {
    test('₹5,00,000 at 2%/month for 12 months is ₹1,20,000', () {
      final interest = twoPercentMonthly.interestBetweenPaise(
        BigInt.from(rs(500000)),
        d(2017, 1, 1),
        d(2018, 1, 1),
      );
      expect(interest, BigInt.from(rs(120000)));
    });

    test('₹4,70,000 at 2%/month for 12 months is ₹1,12,800', () {
      final interest = twoPercentMonthly.interestBetweenPaise(
        BigInt.from(rs(470000)),
        d(2018, 1, 1),
        d(2019, 1, 1),
      );
      expect(interest, BigInt.from(rsp(112800)));
    });
  });

  group('Test D: compound interest', () {
    test('yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption OFF', () {
      const spec = InterestSpec(
        rateScaled: 20000,
        interestType: InterestType.compound,
        compoundingFreq: CompoundingFrequency.yearly,
        compoundExemption: false,
      );
      final interest = spec.periodInterestPaise(
        BigInt.from(rs(100000)),
        period(d(2020, 1, 1), d(2021, 7, 1)),
      );
      // 1,00,000 -> 1,24,000 after year 1 (₹24,000), then 1,24,000 * 2% * 6
      // months = ₹14,880. Total ₹38,880.
      expect(interest, BigInt.from(rs(38880)));
    });

    test('yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption ON', () {
      const spec = InterestSpec(
        rateScaled: 20000,
        interestType: InterestType.compound,
        compoundingFreq: CompoundingFrequency.yearly,
        compoundExemption: true,
      );
      final interest = spec.periodInterestPaise(
        BigInt.from(rs(100000)),
        period(d(2020, 1, 1), d(2021, 7, 1)),
      );
      // ₹24,000 for year 1, then the partial period earns on the ORIGINAL
      // ₹1,00,000: 1,00,000 * 2% * 6 = ₹12,000. Total ₹36,000.
      expect(interest, BigInt.from(rs(36000)));
    });

    test('half-yearly compounding over 18 months has no partial period', () {
      const spec = InterestSpec(
        rateScaled: 20000,
        interestType: InterestType.compound,
        compoundingFreq: CompoundingFrequency.halfYearly,
      );
      final interest = spec.periodInterestPaise(
        BigInt.from(rs(100000)),
        period(d(2020, 1, 1), d(2021, 7, 1)),
      );
      // 1,00,000 * (1 + 0.02*6)^3 - 1,00,000 = 1,00,000 * (1.404928 - 1).
      expect(interest, BigInt.from(rsp(40492, 80)));
    });

    test('quarterly compounding over 18 months', () {
      const spec = InterestSpec(
        rateScaled: 20000,
        interestType: InterestType.compound,
        compoundingFreq: CompoundingFrequency.quarterly,
      );
      final interest = spec.periodInterestPaise(
        BigInt.from(rs(100000)),
        period(d(2020, 1, 1), d(2021, 7, 1)),
      );
      // 1,00,000 * (1.06)^6 - 1,00,000, rounded half-up to the paise.
      expect(interest, BigInt.from(rsp(41851, 91)));
    });

    test('monthly compounding for 12 months is exact to the paise', () {
      const spec = InterestSpec(
        rateScaled: 20000,
        interestType: InterestType.compound,
        compoundingFreq: CompoundingFrequency.monthly,
      );
      final interest = spec.periodInterestPaise(
        BigInt.from(rs(100000)),
        period(d(2020, 1, 1), d(2021, 1, 1)),
      );
      // 1,00,000 * (1.02^12 - 1) = ₹26,824.179456... -> ₹26,824.18.
      expect(interest, BigInt.from(rsp(26824, 18)));
    });

    test('partial period with leftover days uses a 195/30 factor', () {
      const spec = InterestSpec(
        rateScaled: 20000,
        interestType: InterestType.compound,
        compoundingFreq: CompoundingFrequency.yearly,
      );
      final interest = spec.periodInterestPaise(
        BigInt.from(rs(100000)),
        period(d(2020, 1, 1), d(2021, 7, 16)),
      );
      // ₹24,000 + 1,24,000 * 2% * 6.5 = ₹24,000 + ₹16,120.
      expect(interest, BigInt.from(rs(40120)));
    });

    test('exemption ON only changes the partial period', () {
      const spec = InterestSpec(
        rateScaled: 20000,
        interestType: InterestType.compound,
        compoundingFreq: CompoundingFrequency.yearly,
        compoundExemption: true,
      );
      final interest = spec.periodInterestPaise(
        BigInt.from(rs(100000)),
        period(d(2020, 1, 1), d(2021, 7, 16)),
      );
      // ₹24,000 + 1,00,000 * 2% * 6.5 = ₹24,000 + ₹13,000.
      expect(interest, BigInt.from(rs(37000)));
    });
  });

  group('ANNUAL_PERCENT keeps full precision', () {
    test('10% p.a. for 12 months is exactly ₹10,000', () {
      const spec = InterestSpec(
        rateScaled: 100000,
        rateMode: RateMode.annualPercent,
      );
      final interest = spec.interestBetweenPaise(
        BigInt.from(rs(100000)),
        d(2020, 1, 1),
        d(2021, 1, 1),
      );
      expect(interest, BigInt.from(rs(10000)));
    });

    test('10% p.a. for one month is ₹833.33 (1/120, not a decimal)', () {
      const spec = InterestSpec(
        rateScaled: 100000,
        rateMode: RateMode.annualPercent,
      );
      final interest = spec.interestBetweenPaise(
        BigInt.from(rs(100000)),
        d(2020, 1, 1),
        d(2020, 2, 1),
      );
      // 10000000 / 120 = 83333.333... paise -> 83333 paise == ₹833.33.
      expect(interest, BigInt.from(rsp(833, 33)));
    });

    test('12% p.a. for 6 months is exactly ₹6,000', () {
      const spec = InterestSpec(
        rateScaled: 120000,
        rateMode: RateMode.annualPercent,
      );
      final interest = spec.interestBetweenPaise(
        BigInt.from(rs(100000)),
        d(2020, 1, 1),
        d(2020, 7, 1),
      );
      expect(interest, BigInt.from(rs(6000)));
    });

    test('the monthly ratio of 10% p.a. is exactly 1/120', () {
      const spec = InterestSpec(
        rateScaled: 100000,
        rateMode: RateMode.annualPercent,
      );
      expect(
        spec.monthlyRate,
        Rational(BigInt.one, BigInt.from(120)),
      );
    });
  });

  group('MONTHLY_RUPEES scale', () {
    test('2 rupees per hundred per month == 1/50', () {
      expect(
        twoPercentMonthly.monthlyRate,
        Rational(BigInt.one, BigInt.from(50)),
      );
    });

    test('1.25% per month (rateScaled 12500) is exactly 1/80', () {
      const spec = InterestSpec(rateScaled: 12500);
      expect(
        spec.monthlyRate,
        Rational(BigInt.one, BigInt.from(80)),
      );
      final interest = spec.interestBetweenPaise(
        BigInt.from(rs(100000)),
        d(2020, 1, 1),
        d(2020, 2, 1),
      );
      expect(interest, BigInt.from(rs(1250)));
    });
  });

  group('month-end anchors drive accrual, not raw day counts', () {
    test('31 Jan -> 28 Feb accrues a full month', () {
      final interest = twoPercentMonthly.interestBetweenPaise(
        BigInt.from(rs(100000)),
        d(2023, 1, 31),
        d(2023, 2, 28),
      );
      expect(interest, BigInt.from(rs(2000)));
    });

    test('31 Jan -> 29 Feb (leap year) accrues a full month', () {
      final interest = twoPercentMonthly.interestBetweenPaise(
        BigInt.from(rs(100000)),
        d(2024, 1, 31),
        d(2024, 2, 29),
      );
      expect(interest, BigInt.from(rs(2000)));
    });

    test('31 Jan -> 31 Mar accrues exactly two months', () {
      final interest = twoPercentMonthly.interestBetweenPaise(
        BigInt.from(rs(100000)),
        d(2023, 1, 31),
        d(2023, 3, 31),
      );
      expect(interest, BigInt.from(rs(4000)));
    });
  });
}
