// Visual language for Byaj Book.
//
// Two rules drive this file:
//  * Green means lent, red means borrowed - the same convention on every
//    screen, at high contrast, because the ledger is read at a glance.
//  * Noto Sans Devanagari is a *fallback*, never the primary family. That font
//    covers Devanagari (U+0900-U+097F), the rupee sign and ASCII digits, but it
//    has no Latin letters at all, so making it primary would render English text
//    as blank boxes. Roboto stays primary and Devanagari falls through to Noto.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ByajColors {
  const ByajColors._();

  /// Money the user lent out — shown in green with an up arrow.
  static const Color lend = Color(0xFF1B7F3B);

  /// Money the user borrowed — shown in red with a down arrow.
  static const Color borrow = Color(0xFFB3261E);

  static const Color lendSurface = Color(0xFFE6F4EA);
  static const Color borrowSurface = Color(0xFFFCE8E6);

  static const Color warning = Color(0xFF8A5300);
  static const Color warningSurface = Color(0xFFFFF4E0);

  static const Color neutral = Color(0xFF444746);
  static const Color neutralSurface = Color(0xFFECECEC);
}

class ByajTypography {
  const ByajTypography._();

  static const TextStyle title = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const TextStyle amount = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 1.3,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle amountSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle label = TextStyle(
    fontSize: 13,
    height: 1.3,
    color: ByajColors.neutral,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    height: 1.3,
    color: ByajColors.neutral,
  );
}

/// The single font fallback list for the whole app.
const List<String> kFontFallback = <String>['NotoSansDevanagari'];

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1B5E7F),
    ),
    scaffoldBackgroundColor: const Color(0xFFF7F8F8),
    visualDensity: VisualDensity.comfortable,
  );

  final textTheme = base.textTheme.apply(fontFamilyFallback: kFontFallback);

  return base.copyWith(
    textTheme: textTheme,
    appBarTheme: base.appBarTheme.copyWith(
      centerTitle: false,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        fontFamilyFallback: kFontFallback,
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      isDense: true,
      border: OutlineInputBorder(),
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 48),
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          fontFamilyFallback: kFontFallback,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 48),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      labelStyle: const TextStyle(
        fontSize: 13,
        fontFamilyFallback: kFontFallback,
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
    ),
  );
}
