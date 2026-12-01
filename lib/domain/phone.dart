/// Mobile number rules.
///
/// Pure Dart, like the rest of `domain/`, so the same normalization and
/// validation run in the form, in the repository and in a plain unit test
/// without a widget tree.
///
/// One rule set on purpose: three fields with three slightly different rules is
/// how a book ends up holding `98765` next to `+91 98765 43210` next to
/// `9876543210`, and then the Call and WhatsApp handoffs behave differently for
/// each of them.
library;

/// Indian mobile numbers are exactly ten digits, without the country code.
const int kPhoneDigits = 10;

/// Reduces a stored or pasted number to the ten digits the app works with.
///
/// Handles the shapes an older install or a copied contact can hold:
/// `+91 98765-43210` -> `9876543210`, `09876543210` -> `9876543210`,
/// `919876543210` -> `9876543210`. A leading `91` is dropped only when that
/// leaves exactly ten digits, so a number that genuinely starts with 91 is never
/// truncated.
///
/// This is what makes editing a legacy contact work: the form is pre-filled with
/// ten digits instead of a value that fails validation on a field the user never
/// touched.
String normalizePhoneDigits(String? raw) {
  if (raw == null) {
    return '';
  }
  final digits = StringBuffer();
  for (final unit in raw.codeUnits) {
    if (unit >= 0x30 && unit <= 0x39) {
      digits.writeCharCode(unit);
    }
  }
  var value = digits.toString();
  if (value.length == kPhoneDigits + 2 && value.startsWith('91')) {
    value = value.substring(2);
  } else if (value.length == kPhoneDigits + 1 && value.startsWith('0')) {
    value = value.substring(1);
  }
  return value;
}

/// True for blank or exactly ten digits - the only two states a form may save.
///
/// The number stays optional, because plenty of ledger contacts have no phone.
bool isValidPhoneOrBlank(String? value) {
  final digits = value?.trim() ?? '';
  if (digits.isEmpty) {
    return true;
  }
  return digits.length == kPhoneDigits && int.tryParse(digits) != null;
}

/// Inline validation error for a phone field, or `null` when the value may be
/// saved.
///
/// [errorMessage] is passed in rather than looked up so this file stays free of
/// the generated localizations.
String? phoneValidationError(
  String? value, {
  required String errorMessage,
}) {
  return isValidPhoneOrBlank(value) ? null : errorMessage;
}
