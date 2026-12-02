import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:byaj_book/ui/app_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import '../memory_secure_store.dart';

void main() {
  testWidgets('bottom navigation has three tabs in the correct order', (tester) async {
    await tester.pumpWidget(ProviderScope(overrides: [
      personsStreamProvider.overrideWith((ref) => Stream.value([])),
      loansStreamProvider.overrideWith((ref) => Stream.value([])),
      paymentsStreamProvider.overrideWith((ref) => Stream.value([])),
      secureStorageProvider.overrideWithValue(MemorySecureStore()),
    ], child: MaterialApp(
      localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const AppShell(),
    )));
    await tester.pumpAndSettle();
    final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(bar.destinations.map((d) => (d as NavigationDestination).label).toList(),
      ['Calculator', 'Ledger', 'Settings']);
    expect(AppTab.calculator, 0);
    expect(AppTab.ledger, 1);
    expect(AppTab.settings, 2);
    await tester.tap(find.text('Ledger').last);
    await tester.pumpAndSettle();
    expect(tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex, 1);
    await tester.tap(find.text('Settings').last);
    await tester.pumpAndSettle();
    expect(tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex, 2);
  });
}
