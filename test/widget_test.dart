import 'package:byaj_book/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Replaces the `flutter create` template test.
///
/// The point of these is the font stack: the bundled Noto Sans Devanagari has no
/// Latin glyphs, so if it were ever made the *primary* family every English
/// string would render as boxes. These pin the fallback wiring instead.
void main() {
  test('Noto Sans Devanagari is registered as a fallback, not the primary font',
      () {
    expect(kFontFallback, contains('NotoSansDevanagari'));

    final theme = buildTheme();
    expect(theme.textTheme.bodyMedium?.fontFamilyFallback,
        contains('NotoSansDevanagari'));
    expect(theme.textTheme.titleLarge?.fontFamilyFallback,
        contains('NotoSansDevanagari'));
    // The primary family must stay the platform default, never Noto: Noto has
    // no Latin glyphs, so making it primary would blank out all English text.
    expect(theme.textTheme.bodyMedium?.fontFamily, isNot('NotoSansDevanagari'));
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
        theme: buildTheme(),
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
    expect(ByajColors.lend, isNot(ByajColors.borrow));
    // Green for lent, red for borrowed - asserted so a theme tweak cannot
    // silently invert the meaning of the two numbers on every screen. Hue is
    // read through HSLColor rather than the deprecated Color.red/.green getters.
    expect(HSLColor.fromColor(ByajColors.lend).hue, inInclusiveRange(90, 170));
    expect(HSLColor.fromColor(ByajColors.borrow).hue, lessThan(30));
  });
}
