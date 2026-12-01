import 'package:byaj_book/features/ledger/ledger_page.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final theme in [buildLightTheme(), buildDarkTheme()]) {
    testWidgets('ledger shows lending only in ${theme.brightness}', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          personsStreamProvider.overrideWith((ref) => Stream.value([])),
          loansStreamProvider.overrideWith((ref) => Stream.value([])),
          paymentsStreamProvider.overrideWith((ref) => Stream.value([])),
        ],
        child: MaterialApp(
          theme: theme,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const LedgerPage(),
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Total lent'), findsOneWidget);
      expect(find.text('Total borrowed'), findsNothing);
      expect(find.text('Net position'), findsNothing);
      expect(find.text('Borrow'), findsNothing);
      expect(find.text('Lend'), findsNothing);
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
      expect(find.text('Settled'), findsOneWidget);
    });
  }
}
