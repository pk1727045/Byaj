import 'package:byaj_book/domain/rational.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Rational normalization', () {
    test('reduces to lowest terms', () {
      expect(Rational(BigInt.from(2), BigInt.from(4)),
          Rational(BigInt.from(1), BigInt.from(2)));
      expect(Rational(BigInt.from(100000), BigInt.from(12000000)),
          Rational(BigInt.from(1), BigInt.from(120)));
    });

    test('keeps the denominator positive', () {
      final value = Rational(BigInt.from(1), BigInt.from(-2));
      expect(value.numerator, BigInt.from(-1));
      expect(value.denominator, BigInt.from(2));
    });

    test('zero always normalizes to 0/1', () {
      expect(Rational(BigInt.zero, BigInt.from(5)), Rational.zero);
      expect(Rational.zero.isZero, isTrue);
    });

    test('rejects a zero denominator', () {
      expect(
        () => Rational(BigInt.one, BigInt.zero),
        throwsArgumentError,
      );
    });
  });

  group('Rational arithmetic is exact', () {
    test('10% p.a. / 12 stays 1/120, never a float', () {
      final monthly = Rational(
        BigInt.from(100000),
        BigInt.from(12000000),
      );
      expect(monthly, Rational(BigInt.one, BigInt.from(120)));
      expect(monthly.toString(), '1/120');
    });

    test('compound growth (1.24)^2 is exactly 1.5376', () {
      final growth = Rational.one +
          Rational(BigInt.from(24), BigInt.from(100));
      final squared = growth.pow(2);
      // 1.24 reduces to 31/25, so (31/25)^2 == 961/625 - already lowest terms.
      expect(squared.numerator, BigInt.from(961));
      expect(squared.denominator, BigInt.from(625));
      expect(squared.toDouble(), 1.5376);
    });

    test('pow(0) is one and pow(1) is the value itself', () {
      final growth = Rational.one +
          Rational(BigInt.from(2), BigInt.from(100));
      expect(growth.pow(0), Rational.one);
      expect(growth.pow(1), growth);
    });

    test('rejects negative exponents', () {
      expect(() => Rational.one.pow(-1), throwsArgumentError);
    });

    test('multiply and divide keep exactness', () {
      final a = Rational(BigInt.from(1), BigInt.from(3));
      final b = Rational(BigInt.from(1), BigInt.from(7));
      expect(a * b, Rational(BigInt.one, BigInt.from(21)));
      expect(a / b, Rational(BigInt.from(7), BigInt.from(3)));
    });

    test('division by zero throws', () {
      expect(
        () => Rational.one / Rational.zero,
        throwsArgumentError,
      );
    });

    test('comparison uses cross multiplication', () {
      final a = Rational(BigInt.from(1), BigInt.from(3));
      final b = Rational(BigInt.from(1), BigInt.from(2));
      expect(a < b, isTrue);
      expect(b > a, isTrue);
      expect(a <= Rational(BigInt.from(2), BigInt.from(6)), isTrue);
    });
  });

  group('half-up rounding to paise', () {
    BigInt halfUp(int numerator, int denominator) => Rational(
          BigInt.from(numerator),
          BigInt.from(denominator),
        ).toBigIntHalfUp();

    test('rounds .5 up, below .5 down', () {
      expect(halfUp(1, 2), BigInt.one);
      expect(halfUp(1, 3), BigInt.zero);
      expect(halfUp(2, 3), BigInt.one);
      expect(halfUp(5, 2), BigInt.from(3));
      expect(halfUp(3, 2), BigInt.from(2));
    });

    test('₹1,00,000 at 10% p.a. for one month is ₹833.33', () {
      // 10000000 paise * (1/120) = 83333.333... paise -> 83333 paise.
      final paise = Rational.fromInt(10000000) *
          Rational(BigInt.one, BigInt.from(120));
      expect(paise.toBigIntHalfUp(), BigInt.from(83333));
    });

    test('negative ties round away from zero', () {
      expect(halfUp(-1, 2), BigInt.from(-1));
      expect(halfUp(-1, 3), BigInt.zero);
    });

    test('whole rupees rounding', () {
      // 12345 paise == ₹123.45 -> 123 rupees; 12350 paise == ₹123.50 -> 124.
      expect(Rational.fromInt(12345).toRupeesHalfUp(), BigInt.from(123));
      expect(Rational.fromInt(12350).toRupeesHalfUp(), BigInt.from(124));
    });
  });
}
