// Visual language for Byaj Book.
//
// Three rules drive this file:
//  * Green means lent, red means borrowed - the same convention on every
//    screen, at high contrast, because the ledger is read at a glance.
//  * Noto Sans Devanagari is a *fallback*, never the primary family. That font
//    covers Devanagari (U+0900-U+097F), the rupee sign and ASCII digits, but it
//    has no Latin letters at all, so making it primary would render English text
//    as blank boxes. Roboto stays primary and Devanagari falls through to Noto.
//  * No screen may hardcode a background or text colour. Everything semantic
//    comes from [ByajPalette.of], which resolves against the active brightness,
//    so Light and Dark are equally legible by construction.

import 'package:flutter/material.dart';
import 'package:byaj_book/domain/enums.dart';

/// The semantic colour set, resolved per brightness.
///
/// Widgets ask for `ByajPalette.of(context).lend` rather than naming a literal,
/// which is what keeps "lend is green, borrow is red" true in Dark Mode without
/// every call site having to know which theme is active.
@immutable
class ByajPalette {
  const ByajPalette({
    required this.lend,
    required this.borrow,
    required this.lendSurface,
    required this.borrowSurface,
    required this.warning,
    required this.warningSurface,
    required this.neutral,
    required this.neutralSurface,
    required this.card,
    required this.muted,
    required this.resultPanel,
    required this.resultOnPanel,
  });

  /// Money the user lent out — always green, always with an up arrow.
  final Color lend;

  /// Money the user borrowed — always red, always with a down arrow.
  final Color borrow;

  final Color lendSurface;
  final Color borrowSurface;

  final Color warning;
  final Color warningSurface;

  final Color neutral;
  final Color neutralSurface;

  /// Card / panel background.
  final Color card;

  /// Secondary text: labels, captions, hints.
  final Color muted;

  /// The high-contrast Calculator result panel, legible in both themes.
  final Color resultPanel;
  final Color resultOnPanel;

  static const ByajPalette light = ByajPalette(
    lend: Color(0xFF1B7F3B),
    borrow: Color(0xFFB3261E),
    lendSurface: Color(0xFFE6F4EA),
    borrowSurface: Color(0xFFFCE8E6),
    warning: Color(0xFF8A5300),
    warningSurface: Color(0xFFFFF4E0),
    neutral: Color(0xFF444746),
    neutralSurface: Color(0xFFECECEC),
    card: Color(0xFFFFFFFF),
    muted: Color(0xFF5F6362),
    resultPanel: Color(0xFF0F3D2E),
    resultOnPanel: Color(0xFFE8F5EE),
  );

  /// Bright, high-contrast greens and reds: on a dark background the light-mode
  /// values are too dark to read, so the dark palette lifts them.
  static const ByajPalette dark = ByajPalette(
    lend: Color(0xFF6FE08F),
    borrow: Color(0xFFFF8A80),
    lendSurface: Color(0xFF14331F),
    borrowSurface: Color(0xFF3E1A17),
    warning: Color(0xFFFFC46B),
    warningSurface: Color(0xFF3A2A0D),
    neutral: Color(0xFFC4C7C5),
    neutralSurface: Color(0xFF2E3130),
    card: Color(0xFF1E2120),
    muted: Color(0xFFA6AAA8),
    resultPanel: Color(0xFF17513C),
    resultOnPanel: Color(0xFFEAF7F0),
  );

  static ByajPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;

  /// Semantic transaction colors shared by every history view.
  Color eventColor(LogType type) => switch (type) {
        LogType.loanCreated => borrow,
        LogType.paymentAdded => lend,
        LogType.loanSettled => neutral,
        LogType.loanEdited || LogType.paymentEdited => warning,
        LogType.loanReopened => identical(this, dark)
            ? const Color(0xFF80D4F1)
            : const Color(0xFF006784),
        LogType.loanDeleted || LogType.paymentDeleted => identical(this, dark)
            ? const Color(0xFFFFA392)
            : const Color(0xFF9C3029),
      };

  /// Green when the user is owed money, red when they owe, neutral at zero.
  Color net(int netPaise) {
    if (netPaise > 0) {
      return lend;
    }
    if (netPaise < 0) {
      return borrow;
    }
    return neutral;
  }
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

  /// Large centred numerals for the Calculator's principal field.
  static const TextStyle principalInput = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    height: 1.25,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle amountSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  // `label` and `caption` deliberately carry no colour: they inherit the
  // ambient text colour, which is the one thing guaranteed to be legible on
  // the current background in either theme.
  static const TextStyle label = TextStyle(
    fontSize: 13,
    height: 1.3,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    height: 1.3,
  );
}

/// The single font fallback list for the whole app.
const List<String> kFontFallback = <String>['NotoSansDevanagari'];

ThemeData _decorate(ThemeData base, ByajPalette palette) {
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
    cardTheme: base.cardTheme.copyWith(
      color: palette.card,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: base.colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      border: const OutlineInputBorder(),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      labelStyle: textTheme.bodyMedium,
      hintStyle: textTheme.bodyMedium?.copyWith(
        color: base.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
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
    outlinedButtonTheme: const OutlinedButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStatePropertyAll(Size(0, 48)),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      // `ChipThemeData.labelStyle` *replaces* the Material 3 default rather
      // than merging with it - chip.dart resolves
      // `chipTheme.labelStyle ?? chipDefaults.labelStyle!` - so a style with no
      // colour throws away `onSurfaceVariant`/`onSecondaryContainer` too. The
      // label then inherits the ambient `DefaultTextStyle`, which is white
      // inside an AppBar: that is exactly how the Ledger filter labels turned
      // white-on-white. The colour is a `WidgetStateColor` because chip.dart
      // runs the label colour through `WidgetStateProperty.resolveAs`.
      labelStyle: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        fontFamilyFallback: kFontFallback,
        color: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? base.colorScheme.onSecondaryContainer
              : base.colorScheme.onSurface,
        ),
      ),
      backgroundColor: base.colorScheme.surface,
      selectedColor: base.colorScheme.secondaryContainer,
      // The checkmark is only drawn when selected, so one colour is correct and
      // it always matches the selected label.
      checkmarkColor: base.colorScheme.onSecondaryContainer,
      side: WidgetStateBorderSide.resolveWith(
        (states) => states.contains(WidgetState.selected)
            // A selected chip is a filled tint; a hairline outline on top of it
            // only muddies the edge.
            ? const BorderSide(color: Colors.transparent, width: 0)
            : BorderSide(color: base.colorScheme.outlineVariant),
      ),
    ),
    navigationBarTheme: base.navigationBarTheme.copyWith(
      labelTextStyle: WidgetStatePropertyAll(
        textTheme.labelSmall?.copyWith(fontFamilyFallback: kFontFallback),
      ),
    ),
    bottomSheetTheme: base.bottomSheetTheme.copyWith(
      backgroundColor: base.colorScheme.surface,
      surfaceTintColor: Colors.transparent,
    ),
    dialogTheme: base.dialogTheme.copyWith(
      backgroundColor: base.colorScheme.surface,
      surfaceTintColor: Colors.transparent,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      contentTextStyle: textTheme.bodyMedium?.copyWith(
        color: base.colorScheme.onInverseSurface,
      ),
    ),
  );
}

ThemeData buildLightTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1B5E7F),
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF7F8F8),
    visualDensity: VisualDensity.comfortable,
  );
  return _decorate(base, ByajPalette.light);
}

ThemeData buildDarkTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1B5E7F),
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF141615),
    visualDensity: VisualDensity.comfortable,
  );
  return _decorate(base, ByajPalette.dark);
}
