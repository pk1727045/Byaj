import 'package:byaj_book/ui/format.dart';
import 'package:byaj_book/ui/indian_grouping.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every rupee figure in the app goes through one formatter, so these cases are
/// the contract for the Ledger cards, the person list, the loan audit, the
/// calculator, the History rows, the confirmation dialogs, the PDF statement and
/// the share message at the same time.
void main() {
  group('Indian 3-2-2 display grouping', () {
    test('the ladder of magnitudes', () {
      expect(formatMoney(100000, locale: 'en'), '\u20B91,000.00');
      expect(formatMoney(1000000, locale: 'en'), '\u20B910,000.00');
      expect(formatMoney(10000000, locale: 'en'), '\u20B91,00,000.00');
      expect(formatMoney(100000000, locale: 'en'), '\u20B910,00,000.00');
      expect(formatMoney(1000000000, locale: 'en'), '\u20B91,00,00,000.00');
      expect(
        formatMoney(100000000000, locale: 'en'),
        '\u20B91,00,00,00,000.00',
      );
    });

    test('the user\u2019s own figures read the way they wrote them', () {
      // ₹5,00,000 at ₹2/100/month: ₹1,20,000 accrued, ₹1,00,000 pending,
      // ₹2,20,000 owed, ₹7,20,000 total.
      expect(formatMoney(50000000, locale: 'en'), '\u20B95,00,000.00');
      expect(formatMoney(12000000, locale: 'en'), '\u20B91,20,000.00');
      expect(formatMoney(10000000, locale: 'en'), '\u20B91,00,000.00');
      expect(formatMoney(22000000, locale: 'en'), '\u20B92,20,000.00');
      expect(formatMoney(72000000, locale: 'en'), '\u20B97,20,000.00');
      // Test B: principal ₹4,70,000, interest ₹1,12,800, total ₹5,82,800.
      expect(formatMoney(47000000, locale: 'en'), '\u20B94,70,000.00');
      expect(formatMoney(11280000, locale: 'en'), '\u20B91,12,800.00');
      expect(formatMoney(58280000, locale: 'en'), '\u20B95,82,800.00');
    });

    test('zero, negatives and paise', () {
      expect(formatMoney(0, locale: 'en'), '\u20B90.00');
      expect(formatMoney(0, locale: 'en', decimals: false), '\u20B90');
      expect(formatMoney(-10000000, locale: 'en'), '-\u20B91,00,000.00');
      expect(formatMoney(-50, locale: 'en'), '-\u20B90.50');
      // `decimals: false` only drops the paise when they are exactly zero, so
      // a paise-exact figure never silently rounds on screen.
      expect(formatMoney(50000000, locale: 'en', decimals: false), '\u20B95,00,000');
      expect(
        formatMoney(12000050, locale: 'en', decimals: false),
        '\u20B91,20,000.50',
      );
    });

    test('grouping does not follow the UI language', () {
      // A rupee amount must read identically on the English and the Hindi tab.
      // `intl`'s Hindi pattern renders Devanagari numerals, which is exactly the
      // inconsistency this formatter exists to prevent.
      expect(
        formatMoney(58280000, locale: 'hi'),
        formatMoney(58280000, locale: 'en'),
      );
      expect(formatMoney(58280000, locale: 'hi'), '\u20B95,82,800.00');
      expect(formatMoney(58280000, locale: 'en_IN'), '\u20B95,82,800.00');
    });

    test('twelve integer digits still group', () {
      expect(
        formatMoney(99999999999900, locale: 'en'),
        '\u20B99,99,99,99,99,999.00',
      );
    });
  });

  group('the symbol-free forms', () {
    test('formatMoneyBare keeps grouping and paise for PDF columns', () {
      expect(formatMoneyBare(58280000, locale: 'en'), '5,82,800.00');
      expect(formatMoneyBare(-10000000, locale: 'en'), '-1,00,000.00');
      expect(formatMoneyBare(0, locale: 'en'), '0.00');
      expect(formatMoneyBare(50, locale: 'en'), '0.50');
    });

    test('formatRupeesOnly drops the paise but keeps the commas', () {
      expect(formatRupeesOnly(58280000, locale: 'en'), '5,82,800');
      expect(formatRupeesOnly(-10000000, locale: 'en'), '-1,00,000');
      expect(formatRupeesOnly(99, locale: 'en'), '0');
    });
  });

  group('display and input agree', () {
    test('the grouped field text and the label show the same digits', () {
      for (final rupees in [1000, 10000, 100000, 1000000, 10000000]) {
        final typed = formatRupeeInput('$rupees');
        final shown = formatMoney(rupees * 100, locale: 'en', decimals: false)
            .replaceFirst('\u20B9', '');
        expect(typed, shown, reason: '\u20B9$rupees');
      }
    });
  });

  group('amount search', () {
    test('grouping is irrelevant to a search', () {
      expect(amountSearchDigits('100000'), '100000');
      expect(amountSearchDigits('1,00,000'), '100000');
      expect(amountSearchDigits('\u20B91,00,000.00'), '10000000');
      expect(amountSearchDigits('   '), '');
      expect(amountSearchDigits('ramesh'), '');
    });

    test('both spellings of an amount find the same row', () {
      // ₹1,00,000 is 1,00,00,000 paise; a search must work either way.
      const paise = 10000000;
      for (final typed in ['100000', '1,00,000']) {
        final digits = amountSearchDigits(typed);
        final matchesRupees =
            amountSearchDigits(formatRupeesOnly(paise, locale: 'en'))
                .contains(digits);
        expect(matchesRupees, isTrue, reason: typed);
      }
    });
  });

  group('what must NOT be grouped', () {
    test('rates stay plain', () {
      // 12500 scaled is 1.25%; a comma there would read as a rupee amount.
      expect(formatRate(rateScaled: 12500, annual: true, locale: 'en'),
          '1.25% per year');
      expect(formatRate(rateScaled: 20000, annual: false, locale: 'en'),
          '2% per month');
    });

    test('grouping is a no-op below a thousand', () {
      expect(groupIndianDigits('999'), '999');
      expect(groupIndianDigits(''), '');
    });
  });
}
