/// Indian-grouped rupee input.
///
/// One formatter, used by every rupee field, built around three rules:
///  * the digits the user typed are the only source of truth - commas in the
///    field are display sugar and are stripped before anything is parsed;
///  * grouping is done on the digit string itself, so no `double` and no
///    `int.parse` of a 12-digit value ever enters the money path;
///  * the caret is re-derived from "how many digits sit left of it", which is
///    what makes typing, pasting and backspacing in the middle behave.
///
/// The bug this replaces: the old formatter matched the *whole* field against
/// `^(\d*)(\.\d{0,2})?$` and returned `oldValue` when that failed. As soon as
/// the field held `1,000` the comma made the match fail, so the 5th digit was
/// rejected and the field looked frozen at four digits.
library;

import 'package:byaj_book/domain/paise.dart';
import 'package:flutter/services.dart';

/// Integer rupee digits accepted: 12, i.e. up to `99,99,99,99,999`.
const int kMaxRupeeDigits = 12;

bool _isDigitCode(int codeUnit) => codeUnit >= 0x30 && codeUnit <= 0x39;

/// Indian digit grouping of a pure digit string: the last three digits form one
/// group and everything before them groups in pairs.
///
/// `1000` -> `1,000`, `100000` -> `1,00,000`, `10000000` -> `1,00,00,000`.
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
    if (_isDigitCode(unit)) {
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

/// Groups [text] the way the field displays it, e.g. `5000000` -> `50,00,000`.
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

/// Display text with Indian grouping -> exact paise, or `null` when unusable.
///
/// Commas are stripped here, so callers never have to remember to.
int? parseGroupedRupees(String text) =>
    parseRupeesToPaise(text.replaceAll(',', ''));

/// Live Indian grouping for a rupee [TextField], with a correct caret.
///
/// Idempotent by construction: feeding its own output back in yields the same
/// string, so re-formatting an already grouped value cannot reject the edit.
class IndianCurrencyFormatter extends TextInputFormatter {
  const IndianCurrencyFormatter({
    this.allowDecimals = true,
    this.maxDigits = kMaxRupeeDigits,
  });

  final bool allowDecimals;
  final int maxDigits;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text;
    if (raw.isEmpty) {
      return newValue;
    }

    // 1. How much of the number sits left of the caret, counted in digits
    //    rather than characters, because grouping inserts commas around it.
    final caret = newValue.selection.end.clamp(0, raw.length);
    var digitsLeft = 0;
    var fractionLeft = 0;
    var caretInFraction = false;
    var seenDot = false;
    for (var i = 0; i < caret; i++) {
      final unit = raw.codeUnitAt(i);
      if (unit == 0x2E) {
        if (!seenDot) {
          seenDot = true;
          caretInFraction = true;
        }
      } else if (_isDigitCode(unit)) {
        if (seenDot) {
          fractionLeft++;
        } else {
          digitsLeft++;
        }
      }
    }

    // 2. Rebuild the value from its digits only.
    final parts =
        splitRupeeText(raw, maxDigits: maxDigits, allowDecimals: allowDecimals);
    final grouped = groupIndianDigits(parts.digits);
    final text =
        parts.fraction == null ? grouped : '$grouped.${parts.fraction}';

    // 3. Put the caret back after the same number of digits it had.
    var offset = 0;
    if (caretInFraction) {
      offset = grouped.length +
          1 +
          fractionLeft.clamp(0, parts.fraction?.length ?? 0);
    } else {
      final wanted = digitsLeft.clamp(0, parts.digits.length);
      var seen = 0;
      for (var i = 0; i < text.length && seen < wanted; i++) {
        if (_isDigitCode(text.codeUnitAt(i))) {
          seen++;
        }
        offset = i + 1;
      }
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: offset.clamp(0, text.length)),
    );
  }
}
