/// The one implementation of Indian 3-2-2 digit grouping.
///
/// Pure Dart and locale-free on purpose, so the *display* of an amount and the
/// *live formatting* of an amount are literally the same function:
///
/// * `1,000` then `10,000` then `1,00,000` then `10,00,000` then `1,00,00,000`;
/// * always Latin digits, whatever the UI language is. `intl`'s
///   `decimalPattern('hi')` renders Devanagari numerals, which would make the
///   same rupee amount read differently on two tabs of the same app;
/// * no `double`, no `int.parse` of a 12-digit string, no locale symbol table to
///   initialise - the digits go in and commas come out.
///
/// Deliberately *not* applied to: mobile numbers, PINs, dates and years,
/// interest rates, stored integers, CSV columns and JSON backups.
library;

/// Integer rupee digits accepted: 12, i.e. up to `99,99,99,99,999`.
const int kMaxRupeeDigits = 12;

bool isDigitCodeUnit(int codeUnit) => codeUnit >= 0x30 && codeUnit <= 0x39;

/// Indian digit grouping of a pure digit string: the last three digits form one
/// group and everything before them groups in pairs.
///
/// `1000` -> `1,000`, `100000` -> `1,00,000`, `10000000` -> `1,00,00,000`.
/// Strings of three digits or fewer pass through unchanged, and a non-digit
/// input is the caller's mistake - this function does not sanitise.
String groupIndianDigits(String digits) {
  if (digits.length <= 3) {
    return digits;
  }
  final lastThree = digits.substring(digits.length - 3);
  var rest = digits.substring(0, digits.length - 3);
  final pairs = <String>[];
  while (rest.length > 2) {
    pairs.add(rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) {
    pairs.add(rest);
  }
  return '${pairs.reversed.join(',')},$lastThree';
}

/// Splits display text into its integer digits and an optional paise fraction.
///
/// Everything that is not a digit is ignored, only the first `.` counts, the
/// integer part is capped at [maxDigits] digits and the fraction at two.
/// Leading zeroes are dropped (`007` -> `7`) except for a lone `0`, which is
/// kept so `0.50` stays typeable.
({String digits, String? fraction}) splitRupeeText(
  String text, {
  int maxDigits = kMaxRupeeDigits,
  bool allowDecimals = true,
}) {
  final integer = StringBuffer();
  final fraction = StringBuffer();
  var seenDot = false;
  for (final unit in text.codeUnits) {
    if (isDigitCodeUnit(unit)) {
      if (!seenDot) {
        if (integer.length < maxDigits) {
          integer.writeCharCode(unit);
        }
      } else if (fraction.length < 2) {
        fraction.writeCharCode(unit);
      }
    } else if (unit == 0x2E && allowDecimals && !seenDot) {
      seenDot = true;
    }
  }
  var digits = integer.toString();
  if (digits.length > 1) {
    var index = 0;
    while (index < digits.length - 1 && digits.codeUnitAt(index) == 0x30) {
      index++;
    }
    digits = digits.substring(index);
  }
  return (
    digits: digits,
    fraction: allowDecimals && seenDot ? fraction.toString() : null,
  );
}

/// Groups [text] the way a field displays it, e.g. `5000000` -> `50,00,000`.
///
/// Idempotent: feeding its own output back in returns the same string, which is
/// what stops a formatter from rejecting a value it produced itself.
String formatRupeeInput(
  String text, {
  int maxDigits = kMaxRupeeDigits,
  bool allowDecimals = true,
}) {
  final parts =
      splitRupeeText(text, maxDigits: maxDigits, allowDecimals: allowDecimals);
  final grouped = groupIndianDigits(parts.digits);
  return parts.fraction == null ? grouped : '$grouped.${parts.fraction}';
}

/// Removes grouping separators, so `1,00,000` and `100000` parse identically.
String stripGrouping(String text) => text.replaceAll(',', '');
