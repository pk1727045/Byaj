/// Exact rational number (numerator / denominator) built on [BigInt].
///
/// Every intermediate interest value in the app lives in this type. No `double`
/// is ever involved, so values such as `10% p.a. / 12` stay exact instead of
/// becoming `0.008333333333333333`. Rounding to money happens exactly once, at
/// an event boundary, via [toBigIntHalfUp].
///
/// Invariants: [denominator] is always > 0, the pair is always reduced, and
/// zero is always `0/1`.
class Rational implements Comparable<Rational> {
  Rational._(this.numerator, this.denominator);

  /// Builds a reduced rational. [denominator] must be non-zero.
  factory Rational(BigInt numerator, BigInt denominator) {
    if (denominator == BigInt.zero) {
      throw ArgumentError.value(0, 'denominator', 'must not be zero');
    }
    var n = numerator;
    var d = denominator;
    if (d.isNegative) {
      n = -n;
      d = -d;
    }
    if (n == BigInt.zero) {
      return zero;
    }
    final g = n.gcd(d);
    if (g != BigInt.one) {
      n = n ~/ g;
      d = d ~/ g;
    }
    return Rational._(n, d);
  }

  /// Builds a rational from a Dart [int] (used for paise amounts and counts).
  factory Rational.fromInt(int value) =>
      Rational._(BigInt.from(value), BigInt.one);

  /// Builds a rational from a [BigInt] (used for paise amounts).
  factory Rational.fromBigInt(BigInt value) => Rational._(value, BigInt.one);

  final BigInt numerator;
  final BigInt denominator;

  static final Rational zero = Rational._(BigInt.zero, BigInt.one);
  static final Rational one = Rational._(BigInt.one, BigInt.one);

  static final BigInt _two = BigInt.from(2);

  bool get isZero => numerator == BigInt.zero;

  bool get isNegative => numerator.isNegative;

  bool get isWholeNumber => denominator == BigInt.one;

  Rational operator +(Rational other) => Rational(
        numerator * other.denominator + other.numerator * denominator,
        denominator * other.denominator,
      );

  Rational operator -(Rational other) => Rational(
        numerator * other.denominator - other.numerator * denominator,
        denominator * other.denominator,
      );

  Rational operator *(Rational other) => Rational(
        numerator * other.numerator,
        denominator * other.denominator,
      );

  Rational operator /(Rational other) {
    if (other.numerator == BigInt.zero) {
      throw ArgumentError.value(other, 'other', 'cannot divide by zero');
    }
    return Rational(
      numerator * other.denominator,
      denominator * other.numerator,
    );
  }

  Rational operator -() => Rational._(-numerator, denominator);

  /// Exact integer exponentiation by squaring. [exponent] must be >= 0.
  Rational pow(int exponent) {
    if (exponent < 0) {
      throw ArgumentError.value(exponent, 'exponent', 'must be >= 0');
    }
    var result = one;
    var base = this;
    var e = exponent;
    while (e > 0) {
      if (e.isOdd) {
        result = result * base;
      }
      base = base * base;
      e = e >> 1;
    }
    return result;
  }

  /// Rounds half-up (ties away from zero) to a whole number of paise.
  ///
  /// This is the single place where an exact value becomes money.
  BigInt toBigIntHalfUp() {
    final negative = numerator.isNegative;
    final n = numerator.abs();
    final d = denominator; // always positive
    var q = n ~/ d;
    final remainder = n - q * d;
    if (remainder * _two >= d) {
      q += BigInt.one;
    }
    return negative ? -q : q;
  }

  /// Rounds half-up to the nearest whole rupee and returns *rupees*.
  BigInt toRupeesHalfUp() {
    final hundred = BigInt.from(100);
    final n = numerator;
    final d = denominator * hundred;
    return Rational(n, d).toBigIntHalfUp();
  }

  /// Rounds half-up to a [double] — for display only, never for money math.
  double toDouble() => numerator / denominator;

  @override
  int compareTo(Rational other) =>
      (numerator * other.denominator).compareTo(other.numerator * denominator);

  bool operator <(Rational other) => compareTo(other) < 0;

  bool operator <=(Rational other) => compareTo(other) <= 0;

  bool operator >(Rational other) => compareTo(other) > 0;

  bool operator >=(Rational other) => compareTo(other) >= 0;

  @override
  bool operator ==(Object other) =>
      other is Rational &&
      numerator == other.numerator &&
      denominator == other.denominator;

  @override
  int get hashCode => Object.hash(numerator, denominator);

  @override
  String toString() => denominator == BigInt.one
      ? '$numerator'
      : '$numerator/$denominator';
}
