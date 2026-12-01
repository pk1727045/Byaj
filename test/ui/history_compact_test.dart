import 'package:byaj_book/features/history/history_page.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final locale in [const Locale('en'), const Locale('hi')]) {
    for (final theme in [buildLightTheme(), buildDarkTheme()]) {
      testWidgets('three history controls fit at 360dp in $locale ${theme.brightness}', (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(ProviderScope(
          overrides: [
            personsStreamProvider.overrideWith((ref) => Stream.value([])),
            logsStreamProvider.overrideWith((ref) => Stream.value([])),
          ],
          child: MaterialApp(
            locale: locale, theme: theme,
            localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
            supportedLocales: AppLocalizations.supportedLocales,
            home: const HistoryPage(),
          ),
        ));
        await tester.pumpAndSettle();
        expect(find.byType(DropdownButton<int?>), findsOneWidget);
        expect(find.byType(DropdownButton<LogType?>), findsOneWidget);
        expect(find.byIcon(Icons.date_range), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
