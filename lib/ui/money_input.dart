/// Indian-grouped rupee input.
///
/// One formatter, used by every rupee field in the app, built around three
/// rules:
///  * the digits the user typed are the only source of truth - commas in the
///    field are display sugar and are stripped before anything is parsed;
///  * grouping is done on the digit string itself, so no `double` and no
///    `int.parse` of a 12-digit value ever enters the money path;
///  * the caret is re-derived from "how many digits sit left of it", which is
///    what makes typing, pasting and backspacing in the middle behave.
///
/// The grouping itself lives in `indian_grouping.dart`, shared verbatim with the
/// display formatter, so a field and a label can never disagree. Re-exported
/// here so callers that only ever deal with input have one import.
///
/// The bug this replaces: the old formatter matched the *whole* field against
/// `^(\d*)(\.(\d{0,2}))?$` and returned `oldValue` when that failed. As soon as
/// the field held `1,000` the comma made the match fail, so the 5th digit was
/// rejected and the field looked frozen at four digits.
library;

import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/ui/indian_grouping.dart';
import 'package:flutter/services.dart';

export 'package:byaj_book/ui/indian_grouping.dart';

/// Display text with Indian grouping -> exact paise, or `null` when unusable.
///
/// Commas are stripped here, so callers never have to remember to.
int? parseGroupedRupees(String text) => parseRupeesToPaise(stripGrouping(text));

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
      } else if (isDigitCodeUnit(unit)) {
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
        if (isDigitCodeUnit(text.codeUnitAt(i))) {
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
