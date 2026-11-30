import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/rational.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('daysInMonth', () {
    test('handles leap years', () {
      expect(daysInMonth(2024, 2), 29);
      expect(daysInMonth(2023, 2), 28);
      expect(daysInMonth(2000, 2), 29);
      expect(daysInMonth(1900, 2), 28);
      expect(daysInMonth(2023, 12), 31);
      expect(daysInMonth(2023, 4), 30);
    });
  });

  group('addMonthsClamped (month-end anchor rule)', () {
    test('31 Jan + 1 month lands on the last day of February', () {
      expect(addMonthsClamped(DateTime.utc(2023, 1, 31), 1),
          DateTime.utc(2023, 2, 28));
      expect(addMonthsClamped(DateTime.utc(2024, 1, 31), 1),
          DateTime.utc(2024, 2, 29));
    });

    test('31 Jan + 2 months returns to the 31st of March', () {
      expect(addMonthsClamped(DateTime.utc(2023, 1, 31), 2),
          DateTime.utc(2023, 3, 31));
      expect(addMonthsClamped(DateTime.utc(2024, 1, 31), 2),
          DateTime.utc(2024, 3, 31));
    });

    test('31 Jan + 13 months crosses the year boundary', () {
      expect(addMonthsClamped(DateTime.utc(2023, 1, 31), 13),
          DateTime.utc(2024, 2, 29));
    });

    test('a normal day is unaffected by clamping', () {
      expect(addMonthsClamped(DateTime.utc(2023, 1, 15), 1),
          DateTime.utc(2023, 2, 15));
      expect(addMonthsClamped(DateTime.utc(2023, 1, 15), 0),
          DateTime.utc(2023, 1, 15));
    });

    test('time components are ignored (date-only)', () {
      final withTime = DateTime(2023, 1, 31, 23, 59, 59);
      expect(addMonthsClamped(withTime, 1), DateTime.utc(2023, 2, 28));
    });
  });

  group('periodBetween (anchor-day algorithm)', () {
    test('whole years', () {
      final period =
          periodBetween(DateTime.utc(2017, 1, 1), DateTime.utc(2018, 1, 1));
      expect(period.totalMonths, 12);
      expect(period.leftoverDays, 0);
      expect(period.years, 1);
      expect(period.months, 0);
      expect(period.days, 0);
      expect(period.monthsFactor, Rational.fromInt(12));
    });

    test('half a month is exactly 1/2, not 0.5-ish', () {
      final period =
          periodBetween(DateTime.utc(2017, 1, 1), DateTime.utc(2017, 1, 16));
      expect(period.totalMonths, 0);
      expect(period.leftoverDays, 15);
      expect(period.monthsFactor, Rational(BigInt.one, BigInt.from(2)));
      expect(period.monthsFactor.toDouble(), 0.5);
    });

    test('month-end anchors: 31 Jan -> 28 Feb is exactly 1 month', () {
      final period =
          periodBetween(DateTime.utc(2023, 1, 31), DateTime.utc(2023, 2, 28));
      expect(period.totalMonths, 1);
      expect(period.leftoverDays, 0);
      expect(period.anchorDate, DateTime.utc(2023, 2, 28));
    });

    test('month-end anchors: 31 Jan -> 29 Feb in a leap year is 1 month', () {
      final period =
          periodBetween(DateTime.utc(2024, 1, 31), DateTime.utc(2024, 2, 29));
      expect(period.totalMonths, 1);
      expect(period.leftoverDays, 0);
    });

    test('month-end anchors: 31 Jan -> 31 Mar is exactly 2 months', () {
      final period =
          periodBetween(DateTime.utc(2023, 1, 31), DateTime.utc(2023, 3, 31));
      expect(period.totalMonths, 2);
      expect(period.leftoverDays, 0);
      expect(period.monthsFactor, Rational.fromInt(2));
    });

    test('leftover days are counted from the clamped anchor', () {
      final period =
          periodBetween(DateTime.utc(2023, 1, 31), DateTime.utc(2023, 3, 1));
      expect(period.totalMonths, 1);
      expect(period.anchorDate, DateTime.utc(2023, 2, 28));
      expect(period.leftoverDays, 1);
      expect(period.monthsFactor, Rational(BigInt.from(31), BigInt.from(30)));
    });

    test('leap year adds an extra day between 28 Feb and 1 Mar', () {
      final leap =
          periodBetween(DateTime.utc(2024, 2, 28), DateTime.utc(2024, 3, 1));
      expect(leap.totalMonths, 0);
      expect(leap.leftoverDays, 2);

      final nonLeap =
          periodBetween(DateTime.utc(2023, 2, 28), DateTime.utc(2023, 3, 1));
      expect(nonLeap.totalMonths, 0);
      expect(nonLeap.leftoverDays, 1);
    });

    test('years + months + days decompose correctly', () {
      final period =
          periodBetween(DateTime.utc(2020, 1, 1), DateTime.utc(2021, 7, 1));
      expect(period.years, 1);
      expect(period.months, 6);
      expect(period.days, 0);
      expect(period.totalMonths, 18);
    });

    test('same start and end date is a zero period', () {
      final period =
          periodBetween(DateTime.utc(2020, 5, 5), DateTime.utc(2020, 5, 5));
      expect(period.isZero, isTrue);
      expect(period.totalMonths, 0);
      expect(period.leftoverDays, 0);
    });

    test('rejects an end date before the start date', () {
      expect(
        () => periodBetween(DateTime.utc(2020, 5, 5), DateTime.utc(2020, 5, 4)),
        throwsArgumentError,
      );
    });
  });

  group('date key round-trip', () {
    test('formats as YYYY-MM-DD with zero padding', () {
      expect(formatDateKey(DateTime.utc(2023, 1, 5)), '2023-01-05');
      expect(formatDateKey(DateTime.utc(2023, 12, 31)), '2023-12-31');
      expect(formatDateKey(DateTime.utc(2024, 2, 29)), '2024-02-29');
    });

    test('parses back to the same date-only value', () {
      for (final key in ['2023-01-05', '2024-02-29', '1999-12-31']) {
        expect(formatDateKey(parseDateKey(key)), key);
      }
    });

    test('strips local time when parsing to date-only', () {
      expect(dateOnlyFrom(DateTime(2023, 6, 15, 23, 30)),
          DateTime.utc(2023, 6, 15));
    });

    test('rejects impossible and malformed dates', () {
      for (final bad in ['2023-02-30', '2023-13-01', '2023-00-10', 'abc',
          '2023-1-5', '']) {
        expect(() => parseDateKey(bad), throwsFormatException,
            reason: 'expected $bad to be rejected');
      }
    });
  });
}
