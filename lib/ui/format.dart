/// Display formatting.
///
/// Money is formatted from integer paise using only integer arithmetic - the
/// rupee part goes through `intl` for grouping and the paise part is string
/// padded, so no `double` is ever produced, not even for a label. (Going through
/// `paise / 100.0` would be exact for realistic magnitudes but would put a float
/// in the money path, which is exactly what this project forbids.)
library;

import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:intl/intl.dart';


/// Indian grouping, e.g. `₹5,00,000.00`.
String formatMoney(int paise, {required String locale, bool decimals = true}) {
  final negative = paise < 0;
  final magnitude = paise.abs();
  final rupees = magnitude ~/ paisePerRupee;
  final fraction = magnitude % paisePerRupee;
  final grouped = NumberFormat.decimalPattern(locale).format(rupees);
  final sign = negative ? '-' : '';
  if (!decimals && fraction == 0) {
    return '$sign\u20B9$grouped';
  }
  return '$sign\u20B9$grouped.${fraction.toString().padLeft(2, '0')}';
}

/// Whole-rupee display with no symbol, for narrow table columns.
String formatRupeesOnly(int paise, {required String locale}) {
  final negative = paise < 0;
  final magnitude = paise.abs();
  final grouped = NumberFormat.decimalPattern(locale)
      .format(magnitude ~/ paisePerRupee);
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
