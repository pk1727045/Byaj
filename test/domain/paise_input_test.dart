import 'package:byaj_book/domain/paise.dart';
import 'package:flutter_test/flutter_test.dart';

/// The form helpers are pure integer round-trips: rupee text <-> paise and rate
/// text <-> `rateScaled` (4dp). Nothing here may touch `double`, or a typed
/// "1.25" could come back as 1.2499999 and quietly change the interest.
void main() {
  group('paiseToPlainString', () {
    test('formats whole rupees with two decimals', () {
      expect(paiseToPlainString(12000000), '120000.00');
      expect(paiseToPlainString(0), '0.00');
    });

    test('pads single-digit paise', () {
      expect(paiseToPlainString(50000005), '500000.05');
    });

    test('keeps the sign for negative amounts', () {
      expect(paiseToPlainString(-50025), '-500.25');
    });
  });

  group('parseRupeesToPaise', () {
    test('accepts whole rupees and up to two decimals', () {
      expect(parseRupeesToPaise('500000'), 50000000);
      expect(parseRupeesToPaise('500000.50'), 50000050);
      expect(parseRupeesToPaise('500000.5'), 50000050);
      expect(parseRupeesToPaise(' 20000 '), 2000000);
    });

    test('rejects anything else', () {
      expect(parseRupeesToPaise(''), isNull);
      expect(parseRupeesToPaise('abc'), isNull);
      expect(parseRupeesToPaise('-5'), isNull);
      expect(parseRupeesToPaise('500000.505'), isNull);
      expect(parseRupeesToPaise('5,00,000'), isNull);
    });

    test('round-trips through the input formatter', () {
      for (final paise in [0, 1, 99, 100, 50000050, 72000000]) {
        expect(parseRupeesToPaise(paiseToInputString(paise)), paise);
      }
    });
  });

  group('paiseToInputString', () {
    test('omits the fraction when it is zero', () {
      expect(paiseToInputString(50000000), '500000');
      expect(paiseToInputString(0), '0');
    });

    test('keeps the fraction otherwise', () {
      expect(paiseToInputString(50000050), '500000.50');
    });
  });

  group('rateScaled text helpers', () {
    test('rateToInputString trims trailing zeros only', () {
      expect(rateToInputString(20000), '2');
      expect(rateToInputString(12500), '1.25');
      expect(rateToInputString(833), '0.0833');
      expect(rateToInputString(100000), '10');
      expect(rateToInputString(0), '0');
    });

    test('parseRateToScaled accepts at most four decimals', () {
      expect(parseRateToScaled('2'), 20000);
      expect(parseRateToScaled('1.25'), 12500);
      expect(parseRateToScaled('0.0833'), 833);
      expect(parseRateToScaled('10'), 100000);
    });

    test('parseRateToScaled rejects malformed or over-precise input', () {
      expect(parseRateToScaled(''), isNull);
      expect(parseRateToScaled('-2'), isNull);
      expect(parseRateToScaled('2.00005'), isNull);
      expect(parseRateToScaled('2%'), isNull);
    });

    test('round-trips a village rate exactly', () {
      for (final scaled in [20000, 12500, 833, 100000, 0]) {
        expect(parseRateToScaled(rateToInputString(scaled)), scaled);
      }
    });
  });

  group('roundHalfUpToStep', () {
    test('half rounds up, below half rounds down', () {
      expect(roundHalfUpToStep(BigInt.from(123450), 1000), BigInt.from(123000));
      expect(roundHalfUpToStep(BigInt.from(123500), 1000), BigInt.from(124000));
    });
  });
}
