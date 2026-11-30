import 'dart:math' as math;

import 'rational.dart';

/// Date-only calendar helpers.
///
/// Every business date in the app (loan start, payment date, settled date) is a
/// calendar date with no time and no timezone. Internally these are always
/// [DateTime.utc] at midnight, which makes `difference().inDays` exact and
/// immune to IST/DST shifts. Dates are persisted as `YYYY-MM-DD` strings.

/// Builds a date-only value at UTC midnight.
DateTime dateOnly(int year, int month, int day) => DateTime.utc(year, month, day);

/// Strips any time/zone component from [value], keeping the wall-clock date.
DateTime dateOnlyFrom(DateTime value) =>
    DateTime.utc(value.year, value.month, value.day);

/// Formats a date-only value as `YYYY-MM-DD` (the on-disk representation).
String formatDateKey(DateTime value) {
  final d = dateOnlyFrom(value);
  final y = d.year.toString().padLeft(4, '0');
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '$y-$m-$day';
}

final RegExp _dateKeyPattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

/// Parses a `YYYY-MM-DD` key back into a date-only value.
///
/// Throws [FormatException] for anything that is not a real calendar date, so a
/// corrupt backup can never silently move money to a different day.
DateTime parseDateKey(String key) {
  final match = _dateKeyPattern.firstMatch(key);
  if (match == null) {
    throw FormatException('Invalid date, expected YYYY-MM-DD', key);
  }
  final year = int.parse(match.group(1)!);
  final month = int.parse(match.group(2)!);
  final day = int.parse(match.group(3)!);
  if (month < 1 || month > 12) {
    throw FormatException('Invalid month in date', key);
  }
  if (day < 1 || day > daysInMonth(year, month)) {
    throw FormatException('Invalid day in date', key);
  }
  return DateTime.utc(year, month, day);
}

/// Number of days in [month] of [year] (handles leap years).
int daysInMonth(int year, int month) => DateTime.utc(year, month + 1, 0).day;

/// Adds [months] whole months to [date], clamping the day to the end of the
/// target month: `31 Jan + 1 month -> 28/29 Feb`, `31 Jan + 2 months -> 31 Mar`.
DateTime addMonthsClamped(DateTime date, int months) {
  final total = date.year * 12 + (date.month - 1) + months;
  final year = total ~/ 12;
  final month = (total % 12) + 1;
  final day = math.min(date.day, daysInMonth(year, month));
  return DateTime.utc(year, month, day);
}

/// Whole-month + leftover-day span between two date-only values, produced by the
/// anchor-day algorithm. This is the single definition of "elapsed time" used by
/// interest accrual and by the `X yrs Y mths Z days` display on loan cards.
class PeriodBetween {
  const PeriodBetween({
    required this.startDate,
    required this.endDate,
    required this.totalMonths,
    required this.leftoverDays,
    required this.monthsFactor,
  });

  final DateTime startDate;
  final DateTime endDate;

  /// Largest whole number of months `m` with
  /// `addMonthsClamped(startDate, m) <= endDate`.
  final int totalMonths;

  /// Days between the anchor date (`startDate + totalMonths`) and [endDate].
  final int leftoverDays;

  /// Exact `(totalMonths * 30 + leftoverDays) / 30` as a rational, so a half
  /// month is exactly `1/2` and never `0.5`-ish float.
  final Rational monthsFactor;

  int get years => totalMonths ~/ 12;

  int get months => totalMonths % 12;

  int get days => leftoverDays;

  bool get isZero => totalMonths == 0 && leftoverDays == 0;

  /// The date `startDate + totalMonths` (day clamped to month end).
  DateTime get anchorDate => addMonthsClamped(startDate, totalMonths);

  @override
  String toString() =>
      'PeriodBetween($years yrs $months mths $days days, factor $monthsFactor)';
}

/// Computes the anchor-day period between [startDate] and [endDate].
///
/// Throws [ArgumentError] if [endDate] is before [startDate]; callers must treat
/// that as a validation error rather than a negative accrual.
PeriodBetween periodBetween(DateTime startDate, DateTime endDate) {
  final start = dateOnlyFrom(startDate);
  final end = dateOnlyFrom(endDate);
  if (end.isBefore(start)) {
    throw ArgumentError.value(
      formatDateKey(end),
      'endDate',
      'must not be before startDate ${formatDateKey(start)}',
    );
  }

  // Upper bound: the calendar month gap. Clamping can make the anchored date
  // overshoot, so walk back until it lands on or before `end`.
  var months = (end.year - start.year) * 12 + (end.month - start.month);
  while (months > 0 && addMonthsClamped(start, months).isAfter(end)) {
    months--;
  }

  final anchor = addMonthsClamped(start, months);
  final leftoverDays = end.difference(anchor).inDays;

  return PeriodBetween(
    startDate: start,
    endDate: end,
    totalMonths: months,
    leftoverDays: leftoverDays,
    monthsFactor: Rational(
      BigInt.from(months * 30 + leftoverDays),
      BigInt.from(30),
    ),
  );
}
