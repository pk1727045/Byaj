import 'package:byaj_book/ui/money_input.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Feeds [text] through [formatter] one character at a time, the way a keyboard
/// does, carrying the caret along. This is what catches the old bug: the
/// formatter saw its own commas as invalid input and rejected the fifth digit.
TextEditingValue typeThrough(
  TextInputFormatter formatter,
  String text, {
  TextEditingValue? start,
}) {
  var value = start ??
      const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
  for (final char in text.split('')) {
    final offset = value.selection.end;
    final next = TextEditingValue(
      text: value.text.replaceRange(offset, offset, char),
      selection: TextSelection.collapsed(offset: offset + 1),
    );
    value = formatter.formatEditUpdate(value, next);
  }
  return value;
}

void main() {
  const formatter = IndianCurrencyFormatter();

  group('Indian grouping while typing', () {
    test('five digits reach 10,000 instead of stopping at four', () {
      // The regression: `1,000` + `5` used to be rejected outright.
      expect(typeThrough(formatter, '10000').text, '10,000');
    });

    test('7, 10 and 12 digits all group the Indian way', () {
      expect(typeThrough(formatter, '5000000').text, '50,00,000');
      expect(typeThrough(formatter, '1000000000').text, '1,00,00,00,000');
      // 12 digits: the last three, then pairs - 9,99,99,99,99,999.
      expect(typeThrough(formatter, '999999999999').text, '9,99,99,99,99,999');
    });

    test('every keystroke from 1 to 12 digits is accepted', () {
      const digits = '123456789012';
      var value = const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
      for (var i = 1; i <= digits.length; i++) {
        value = typeThrough(formatter, digits[i - 1], start: value);
        // The field must hold exactly the digits typed so far.
        expect(
          value.text.replaceAll(',', ''),
          digits.substring(0, i),
          reason: 'after $i keystrokes',
        );
        // ...and the caret stays at the end while typing forward.
        expect(value.selection.end, value.text.length,
            reason: 'after $i keystrokes');
      }
      expect(value.text, '1,23,45,67,89,012');
    });

    test('the 13th digit is refused, not wrapped or truncated silently', () {
      final value = typeThrough(formatter, '1234567890123');
      expect(value.text.replaceAll(',', ''), '123456789012');
      expect(value.text, '1,23,45,67,89,012');
    });

    test('leading zeroes collapse, so 007 reads as 7', () {
      expect(typeThrough(formatter, '007').text, '7');
      expect(typeThrough(formatter, '0').text, '0');
    });
  });

  group('caret handling', () {
    test('pasting a long number lands the caret at the end', () {
      final value = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '',
          selection: TextSelection.collapsed(offset: 0),
        ),
        const TextEditingValue(
          text: '5000000',
          selection: TextSelection.collapsed(offset: 7),
        ),
      );
      expect(value.text, '50,00,000');
      expect(value.selection.end, '50,00,000'.length);
    });

    test('inserting in the middle keeps the caret after the new digit', () {
      final typed = typeThrough(formatter, '100000');
      expect(typed.text, '1,00,000');

      // Put the caret between `1,` and `00,000`, then type a 5.
      final inserted = formatter.formatEditUpdate(
        typed,
        TextEditingValue(
          text: '1,500,000',
          selection: const TextSelection.collapsed(offset: 3),
        ),
      );
      expect(inserted.text, '15,00,000');
      expect(inserted.selection.end, 2);
    });

    test('backspacing the last digit re-groups without locking up', () {
      final typed = typeThrough(formatter, '100000');
      final afterDelete = formatter.formatEditUpdate(
        typed,
        TextEditingValue(
          text: typed.text.substring(0, typed.text.length - 1),
          selection: TextSelection.collapsed(offset: typed.text.length - 1),
        ),
      );
      expect(afterDelete.text, '10,000');
      expect(afterDelete.selection.end, afterDelete.text.length);
    });

    test('clearing the field is allowed', () {
      final cleared = formatter.formatEditUpdate(
        typeThrough(formatter, '100000'),
        const TextEditingValue(
          text: '',
          selection: TextSelection.collapsed(offset: 0),
        ),
      );
      expect(cleared.text, '');
    });
  });

  group('paise', () {
    test('two decimals survive grouping', () {
      expect(typeThrough(formatter, '1000.50').text, '1,000.50');
      expect(typeThrough(formatter, '0.5').text, '0.5');
    });

    test('a third decimal is dropped', () {
      expect(typeThrough(formatter, '1.234').text, '1.23');
    });

    test('the parser strips commas before touching the money path', () {
      expect(parseGroupedRupees('1,00,000'), 10000000);
      expect(parseGroupedRupees('50,00,000.25'), 500000025);
      expect(parseGroupedRupees('9,99,99,99,99,999'), 99999999999900);
      expect(parseGroupedRupees(''), isNull);
      expect(parseGroupedRupees('abc'), isNull);
    });

    test('grouping is idempotent, so re-formatting is a no-op', () {
      for (final raw in ['1000', '100000', '5000000.5', '999999999999']) {
        final once = formatRupeeInput(raw);
        expect(formatRupeeInput(once), once, reason: raw);
      }
    });
  });
}
