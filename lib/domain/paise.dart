/// Money helpers. Everything is integer paise (1 rupee == 100 paise).
///
/// There is no `double` anywhere in the money path: values arrive as `int`
/// paise, are computed in `BigInt`/`Rational`, and are converted back to `int`
/// paise only at the end of an event.
library;

import 'enums.dart';

const int paisePerRupee = 100;

/// Rupees (whole) -> paise, for form inputs.
int rupeesToPaise(int rupees) => rupees * paisePerRupee;

/// Converts a computed `BigInt` paise amount to `int` paise.
///
/// Throws instead of silently wrapping if a value ever exceeded the 64-bit
/// range (~₹9.2e16), which would corrupt the ledger rather than crash.
int paiseToInt(BigInt valuePaise) {
  if (valuePaise.bitLength > 62) {
    throw RangeError('amount too large to store as int paise: $valuePaise');
  }
  return valuePaise.toInt();
}

/// Rounds [valuePaise] half-up to the nearest multiple of [stepPaise].
BigInt roundHalfUpToStep(BigInt valuePaise, int stepPaise) {
  if (stepPaise <= 1) {
    return valuePaise;
  }
  final step = BigInt.from(stepPaise);
  final negative = valuePaise.isNegative;
  final magnitude = valuePaise.abs();
  var units = magnitude ~/ step;
  final remainder = magnitude - units * step;
  if (remainder * BigInt.from(2) >= step) {
    units += BigInt.one;
  }
  final rounded = units * step;
  return negative ? -rounded : rounded;
}

/// Applies a loan's display rounding to a final payable total.
///
/// Used only for displayed/payable figures (settlement amounts, statement
/// totals). Intermediate accruals must never go through this.
int applyRounding(BigInt valuePaise, RoundingMode mode) {
  if (mode == RoundingMode.none) {
    return paiseToInt(valuePaise);
  }
  return paiseToInt(roundHalfUpToStep(valuePaise, mode.stepPaise));
}

/// [applyRounding] for amounts already held as `int` paise.
int applyRoundingToPaise(int valuePaise, RoundingMode mode) {
  if (mode == RoundingMode.none) {
    return valuePaise;
  }
  return paiseToInt(
    roundHalfUpToStep(BigInt.from(valuePaise), mode.stepPaise),
  );
}

/// Plain decimal paise string, e.g. `12000000` -> `"120000.00"`.
///
/// Locale-free by design: CSV exports and JSON backups must be stable, and the
/// grouped `₹5,00,000.00` form is produced in the presentation layer with `intl`.
String paiseToPlainString(int paise) {
  final negative = paise < 0;
  final magnitude = paise.abs();
  final rupees = magnitude ~/ paisePerRupee;
  final paisePart = (magnitude % paisePerRupee).toString().padLeft(2, '0');
  return '${negative ? '-' : ''}$rupees.$paisePart';
}

/// Parses a plain decimal rupee string ("500000" or "500000.50") into paise.
///
/// Returns `null` for anything that is not a non-negative amount with at most
/// two decimal places, so form validation can reject input without parsing
/// floats (which would reintroduce rounding errors).
int? parseRupeesToPaise(String input) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  final match = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(trimmed);
  if (match == null) {
    return null;
  }
  final rupees = int.tryParse(match.group(1)!);
  if (rupees == null) {
    return null;
  }
  final fractionText = match.group(2);
  final fraction = fractionText == null
      ? 0
      : int.parse(fractionText.padRight(2, '0'));
  return rupees * paisePerRupee + fraction;
}

/// Rupee input text, e.g. `50000000` paise -> `"500000"`, `50000050` -> `"500000.50"`.
String paiseToInputString(int paise) {
  final rupees = paise ~/ paisePerRupee;
  final fraction = paise % paisePerRupee;
  return fraction == 0 ? '$rupees' : paiseToPlainString(paise);
}

/// Rate input text from the 4-decimal scaled form, e.g. `20000` -> `"2"`,
/// `12500` -> `"1.25"`.
String rateToInputString(int rateScaled) {
  final whole = rateScaled ~/ 10000;
  final fraction = rateScaled % 10000;
  if (fraction == 0) {
    return '$whole';
  }
  final digits =
      fraction.toString().padLeft(4, '0').replaceAll(RegExp(r'0+$'), '');
  return '$whole.$digits';
}

/// Parses a typed rate into the 4-decimal scaled integer.
///
/// Returns `null` for anything that is not a non-negative number with at most
/// four decimal places, so the form can reject it without touching floats.
int? parseRateToScaled(String input) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  final match = RegExp(r'^(\d+)(?:\.(\d{1,4}))?$').firstMatch(trimmed);
  if (match == null) {
    return null;
  }
  final whole = int.tryParse(match.group(1)!);
  if (whole == null) {
    return null;
  }
  final fractionText = match.group(2);
  final fraction = fractionText == null
      ? 0
      : int.parse(fractionText.padRight(4, '0'));
  return whole * 10000 + fraction;
}
