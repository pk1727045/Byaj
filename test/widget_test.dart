import 'package:byaj_book/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Replaces the `flutter create` template test.
///
/// The point of these is the font stack and the semantic colours: the bundled
/// Noto Sans Devanagari has no Latin glyphs, so if it were ever made the
/// *primary* family every English string would render as boxes; and lend must
/// stay green while borrow stays red in *both* brightnesses, because the whole
/// ledger is read from those two hues.
void main() {
  test('Noto Sans Devanagari is registered as a fallback, not the primary font',
      () {
    expect(kFontFallback, contains('NotoSansDevanagari'));

    for (final theme in [buildLightTheme(), buildDarkTheme()]) {
      expect(theme.textTheme.bodyMedium?.fontFamilyFallback,
          contains('NotoSansDevanagari'));
      expect(theme.textTheme.titleLarge?.fontFamilyFallback,
          contains('NotoSansDevanagari'));
      // The primary family must stay the platform default, never Noto: Noto has
      // no Latin glyphs, so making it primary would blank out all English text.
      expect(
          theme.textTheme.bodyMedium?.fontFamily, isNot('NotoSansDevanagari'));
    }
  });

  test('both brightnesses are built from a matching palette', () {
    expect(buildLightTheme().brightness, Brightness.light);
    expect(buildDarkTheme().brightness, Brightness.dark);
    // Cards must actually differ, otherwise "Dark Mode" is a no-op.
    expect(buildLightTheme().cardTheme.color,
        isNot(buildDarkTheme().cardTheme.color));
  });

  test('money text uses tabular figures so columns line up', () {
    expect(
      ByajTypography.amount.fontFeatures,
      contains(const FontFeature.tabularFigures()),
    );
  });

  testWidgets('Devanagari and Latin text both lay out without error',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildLightTheme(),
        darkTheme: buildDarkTheme(),
        home: const Scaffold(
          body: Column(
            children: [
              Text('नवीन कुमार मेघीपुर'),
              Text('Total lent ₹5,00,000.00'),
            ],
          ),
        ),
      ),
    );

    expect(find.text('नवीन कुमार मेघीपुर'), findsOneWidget);
    expect(find.text('Total lent ₹5,00,000.00'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('lend and borrow stay visually distinct', (tester) async {
    for (final palette in [ByajPalette.light, ByajPalette.dark]) {
      expect(palette.lend, isNot(palette.borrow));
      // Green for lent, red for borrowed - asserted so a theme tweak cannot
      // silently invert the meaning of the two numbers on every screen. Hue is
      // read through HSLColor rather than the deprecated Color.red/.green
      // getters.
      expect(HSLColor.fromColor(palette.lend).hue, inInclusiveRange(90, 170));
      expect(HSLColor.fromColor(palette.borrow).hue, lessThan(30));
      // Net position must be neutral at zero and pick a side otherwise.
      expect(palette.net(0), palette.neutral);
      expect(palette.net(100), palette.lend);
      expect(palette.net(-100), palette.borrow);
    }
    // The context-free constants stay the light palette, which is what the
    // non-widget code paths use.
    expect(ByajColors.lend, ByajPalette.light.lend);
  });
}
