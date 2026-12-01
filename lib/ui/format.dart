/// Display formatting.
///
/// Money is formatted from integer paise using only integer arithmetic - the
/// rupee part is grouped by `groupIndianDigits` and the paise part is string
/// padded, so no `double` is ever produced, not even for a label. (Going through
/// `paise / 100.0` would be exact for realistic magnitudes but would put a float
/// in the money path, which is exactly what this project forbids.)
///
/// Grouping is Indian 3-2-2 everywhere and never follows the UI language: the
/// `locale` parameters here drive *dates*, while rupee amounts always read
/// `1,00,000`. Doing that through `intl`'s locale pattern instead would render
/// Devanagari numerals under Hindi and Western grouping under `en_US`, so the
/// same balance would look different on two tabs of the same app.
library;

import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/ui/indian_grouping.dart';
import 'package:intl/intl.dart';


/// Indian grouping, e.g. `₹5,00,000.00`.
///
/// [decimals] false drops the paise only when they are exactly zero, so a whole
/// rupee total reads `₹5,00,000` and a paise-exact one still reads `₹5,00,000.25`.
String formatMoney(int paise, {required String locale, bool decimals = true}) {
  final negative = paise < 0;
  final magnitude = paise.abs();
  final rupees = magnitude ~/ paisePerRupee;
  final fraction = magnitude % paisePerRupee;
  final grouped = groupIndianDigits('$rupees');
  final sign = negative ? '-' : '';
  if (!decimals && fraction == 0) {
    return '$sign\u20B9$grouped';
  }
  return '$sign\u20B9$grouped.${fraction.toString().padLeft(2, '0')}';
}

/// The same grouping without the `₹`, for the tight columns of a PDF statement.
String formatMoneyBare(int paise, {required String locale}) {
  final negative = paise < 0;
  final magnitude = paise.abs();
  final rupees = magnitude ~/ paisePerRupee;
  final fraction = magnitude % paisePerRupee;
  final grouped = groupIndianDigits('$rupees');
  return '${negative ? '-' : ''}$grouped'
      '.${fraction.toString().padLeft(2, '0')}';
}

/// Whole-rupee display with no symbol, for narrow table columns.
String formatRupeesOnly(int paise, {required String locale}) {
  final negative = paise < 0;
  final magnitude = paise.abs();
  final grouped = groupIndianDigits('${magnitude ~/ paisePerRupee}');
  return '${negative ? '-' : ''}$grouped';
}

/// `dd/MM/yyyy`, the format the whole app uses.
String formatDate(DateTime date, {required String locale}) =>
    DateFormat('dd/MM/yyyy', locale).format(date);

/// `dd MMM yyyy`, for statement headers where the month reads better.
String formatDateLong(DateTime date, {required String locale}) =>
    DateFormat('dd MMM yyyy', locale).format(date);

/// `dd MMM yyyy, hh:mm a`, for the history feed.
String formatTimestamp(DateTime moment, {required String locale}) =>
    DateFormat('dd MMM yyyy, hh:mm a', locale).format(moment.toLocal());

/// `X yrs Y mths Z days`, matching the domain's anchor-day decomposition.
String formatElapsed(PeriodBetween period) {
  final parts = <String>[];
  if (period.years > 0) {
    parts.add('${period.years} yr${period.years == 1 ? '' : 's'}');
  }
  if (period.months > 0) {
    parts.add('${period.months} mth${period.months == 1 ? '' : 's'}');
  }
  if (period.days > 0 || parts.isEmpty) {
    parts.add('${period.days} day${period.days == 1 ? '' : 's'}');
  }
  return parts.join(' ');
}

/// Rate label, e.g. `2% per month` or `12% per year`.
///
/// Rates are deliberately *not* grouped: `1,250%` would be a nonsense reading of
/// a rate, and a rate is never a rupee amount.
String formatRate({
  required int rateScaled,
  required bool annual,
  required String locale,
}) {
  final whole = rateScaled ~/ 10000;
  final fraction = rateScaled % 10000;
  final text = fraction == 0
      ? '$whole'
      : '$whole.${fraction.toString().padLeft(4, '0').replaceAll(RegExp(r'0+$'), '')}';
  return '$text% per ${annual ? 'year' : 'month'}';
}

/// Everything searchable about an amount a user typed into a search box.
///
/// Returns the digits with grouping removed, so a History search for `100000`
/// and a search for `1,00,000` find the same rows. Empty once nothing but
/// separators is left, which callers read as "not an amount search".
String amountSearchDigits(String typed) {
  final digits = StringBuffer();
  for (final unit in typed.codeUnits) {
    if (isDigitCodeUnit(unit)) {
      digits.writeCharCode(unit);
    }
  }
  return digits.toString();
}
