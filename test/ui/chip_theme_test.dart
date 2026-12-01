import 'package:byaj_book/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final theme in [buildLightTheme(), buildDarkTheme()]) {
    testWidgets('filter chips use contrasting colors in ${theme.brightness}',
        (tester) async {
      await tester.pumpWidget(MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Wrap(children: [
            FilterChip(label: const Text('All'), selected: true, onSelected: (_) {}),
            FilterChip(label: const Text('Lend'), onSelected: (_) {}),
          ]),
        ),
      ));
      final chipTheme = theme.chipTheme;
      final selected = WidgetStateProperty.resolveAs<Color?>(
          chipTheme.labelStyle!.color, {WidgetState.selected})!;
      final unselected = WidgetStateProperty.resolveAs<Color?>(
          chipTheme.labelStyle!.color, <WidgetState>{})!;
      double contrast(Color a, Color b) {
        final x = a.computeLuminance();
        final y = b.computeLuminance();
        return (x > y ? x + .05 : y + .05) /
            (x > y ? y + .05 : x + .05);
      }
      expect(contrast(selected, chipTheme.selectedColor!), greaterThanOrEqualTo(4.5));
      expect(contrast(unselected, chipTheme.backgroundColor!), greaterThanOrEqualTo(4.5));
      expect(chipTheme.checkmarkColor, selected);
      for (final label in ['All', 'Lend']) {
        final style = tester.widget<DefaultTextStyle>(find.ancestor(
          of: find.text(label), matching: find.byType(DefaultTextStyle)).first).style;
        expect(style.color, label == 'All' ? selected : unselected);
      }
    });
  }
}
