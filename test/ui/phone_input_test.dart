import 'package:byaj_book/domain/phone.dart';
import 'package:byaj_book/ui/phone_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// The mobile number rule: digits only, at most ten, blank allowed, anything
/// else rejected with a message the user can act on.
void main() {
  group('normalizePhoneDigits', () {
    test('keeps a clean ten-digit number as it is', () {
      expect(normalizePhoneDigits('9876543210'), '9876543210');
    });

    test('strips spaces, dashes, brackets and a leading plus', () {
      expect(normalizePhoneDigits('+91 98765-43210'), '9876543210');
      expect(normalizePhoneDigits('098765 43210'), '9876543210');
      expect(normalizePhoneDigits('(98765) 43210'), '9876543210');
    });

    test('drops a country code only when ten digits are left', () {
      expect(normalizePhoneDigits('919876543210'), '9876543210');
      // Thirteen digits with a 91 prefix is not an Indian mobile; leave the
      // digits alone rather than guessing.
      expect(normalizePhoneDigits('9198765432100'), '9198765432100');
    });

    test('a number that genuinely starts with 91 is not truncated', () {
      expect(normalizePhoneDigits('9123456789'), '9123456789');
    });

    test('empty and null both mean "no number"', () {
      expect(normalizePhoneDigits(null), '');
      expect(normalizePhoneDigits(''), '');
      expect(normalizePhoneDigits('   '), '');
      expect(normalizePhoneDigits('abc'), '');
    });
  });

  group('validation', () {
    test('blank is valid - the number is optional', () {
      expect(isValidPhoneOrBlank(null), isTrue);
      expect(isValidPhoneOrBlank(''), isTrue);
      expect(isValidPhoneOrBlank('   '), isTrue);
      expect(phoneValidationError(null, errorMessage: 'bad'), isNull);
      expect(phoneValidationError('', errorMessage: 'bad'), isNull);
    });

    test('exactly ten digits is valid', () {
      expect(isValidPhoneOrBlank('9876543210'), isTrue);
      expect(phoneValidationError('9876543210', errorMessage: 'bad'), isNull);
    });

    test('one to nine digits are rejected with the supplied message', () {
      for (var length = 1; length <= 9; length++) {
        final value = '9' * length;
        expect(
          isValidPhoneOrBlank(value),
          isFalse,
          reason: '$length digits must be rejected',
        );
        expect(
          phoneValidationError(value, errorMessage: 'Enter a 10-digit number'),
          'Enter a 10-digit number',
          reason: '$length digits must explain themselves',
        );
      }
    });

    test('eleven or more digits are rejected', () {
      expect(isValidPhoneOrBlank('98765432100'), isFalse);
      expect(isValidPhoneOrBlank('987654321012'), isFalse);
    });

    test('non-digits are rejected', () {
      expect(isValidPhoneOrBlank('98765abc10'), isFalse);
      expect(isValidPhoneOrBlank('98765 4321'), isFalse);
    });
  });

  group('the field itself', () {
    /// Applies a formatter list the way `EditableText` does, in order.
    TextEditingValue applyFormatters(
      List<TextInputFormatter> formatters,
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
        var next = TextEditingValue(
          text: value.text.replaceRange(offset, offset, char),
          selection: TextSelection.collapsed(offset: offset + 1),
        );
        for (final formatter in formatters) {
          next = formatter.formatEditUpdate(value, next);
        }
        value = next;
      }
      return value;
    }

    test('typing stops at ten digits', () {
      final result = applyFormatters(phoneFormatters(), '987654321012345');
      expect(result.text, '9876543210');
    });

    test('letters, spaces and a plus never reach the field', () {
      final result = applyFormatters(phoneFormatters(), '+91 98765-43210x');
      // Assert the invariant rather than one exact truncation: the point is that
      // nothing but a digit survives and the cap holds.
      expect(result.text, matches(RegExp(r'^\d{0,10}$')));
      expect(result.text.length, lessThanOrEqualTo(kPhoneDigits));
    });

    test('the list is digitsOnly followed by a ten-character cap', () {
      final formatters = phoneFormatters();
      expect(formatters, hasLength(2));
      expect(formatters[0], isA<FilteringTextInputFormatter>());
      expect(formatters[1], isA<LengthLimitingTextInputFormatter>());
      expect(kPhoneDigits, 10);
    });
  });

  group('in a real form', () {
    Future<String?> validateInForm(WidgetTester tester, String typed) async {
      final key = GlobalKey<FormState>();
      String? captured;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Form(
              key: key,
              child: TextFormField(
                inputFormatters: phoneFormatters(),
                keyboardType: TextInputType.number,
                validator: (value) {
                  captured = phoneValidationError(
                    value,
                    errorMessage: 'Enter a 10-digit mobile number',
                  );
                  return captured;
                },
              ),
            ),
          ),
        ),
      );
      await tester.enterText(find.byType(TextFormField), typed);
      key.currentState!.validate();
      await tester.pump();
      return captured;
    }

    testWidgets('a ten-digit number validates', (tester) async {
      expect(await validateInForm(tester, '9876543210'), isNull);
    });

    testWidgets('a blank field validates', (tester) async {
      expect(await validateInForm(tester, ''), isNull);
    });

    testWidgets('nine digits are refused and the field still holds them',
        (tester) async {
      expect(
        await validateInForm(tester, '987654321'),
        'Enter a 10-digit mobile number',
      );
      expect(find.text('987654321'), findsOneWidget);
    });

    testWidgets('pasting a long number is capped, not rejected',
        (tester) async {
      // A paste arrives as one edit, which is the path a length formatter has
      // to survive without dropping the whole paste.
      final key = GlobalKey<FormState>();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Form(
              key: key,
              child: TextFormField(inputFormatters: phoneFormatters()),
            ),
          ),
        ),
      );
      await tester.enterText(find.byType(TextFormField), '987654321098765');
      expect(find.text('9876543210'), findsOneWidget);
      expect(key.currentState!.validate(), isTrue);
    });
  });
}
