import 'package:byaj_book/features/history/history_page.dart';
import 'package:byaj_book/features/ledger/ledger_page.dart';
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
      testWidgets('history button fits and opens history at 360dp $locale ${theme.brightness}', (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(ProviderScope(
          overrides: [
            personsStreamProvider.overrideWith((ref) => Stream.value([])),
            loansStreamProvider.overrideWith((ref) => Stream.value([])),
            paymentsStreamProvider.overrideWith((ref) => Stream.value([])),
            logsStreamProvider.overrideWith((ref) => Stream.value([])),
          ],
          child: MaterialApp(locale: locale, theme: theme,
            localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
            supportedLocales: AppLocalizations.supportedLocales, home: const LedgerPage()),
        ));
        await tester.pumpAndSettle();
        expect(find.byIcon(Icons.history), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.byIcon(Icons.history));
        await tester.pumpAndSettle();
        expect(find.byType(HistoryPage), findsOneWidget);
        expect(find.byType(BackButton), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
