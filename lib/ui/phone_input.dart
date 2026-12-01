/// Mobile number input: digits only, exactly ten of them, or blank.
///
/// The rules themselves live in `domain/phone.dart`, shared with the repository
/// that stores the value. Only the [TextInputFormatter] list is here, because
/// that is the part that needs Flutter.
library;

import 'package:byaj_book/domain/phone.dart';
import 'package:flutter/services.dart';

export 'package:byaj_book/domain/phone.dart';

/// Formatters for every phone field in the app.
///
/// Not a `const` list: `FilteringTextInputFormatter.digitsOnly` is a static
/// final and `LengthLimitingTextInputFormatter` has no const constructor, so
/// writing `const [...]` here is a compile error rather than a lint.
///
/// `digitsOnly` runs first, so a paste of `+91 98765-43210` arrives at the length
/// limiter already reduced to `91987654321` - capped, never rejected. The saved
/// value is then normalized by [normalizePhoneDigits].
List<TextInputFormatter> phoneFormatters() => <TextInputFormatter>[
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(kPhoneDigits),
    ];
