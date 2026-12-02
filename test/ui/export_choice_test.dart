import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/ui/export_choice.dart';
import 'package:byaj_book/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final locale in [const Locale('en'), const Locale('hi')]) {
    for (final theme in [buildLightTheme(), buildDarkTheme()]) {
      for (final whatsapp in [false, true]) {
        testWidgets('export chooser fits $locale ${theme.brightness} whatsapp=$whatsapp', (tester) async {
          tester.view.physicalSize = const Size(360, 800);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          ExportChoice? selected;
          await tester.pumpWidget(MaterialApp(locale: locale, theme: theme,
            localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: Builder(builder: (context) => TextButton(
              onPressed: () async { selected = await showExportChoice(context, title: 'Test', whatsapp: whatsapp); },
              child: const Text('Open')))),
          ));
          await tester.tap(find.text('Open'));
          await tester.pumpAndSettle();
          expect(find.byType(ListTile), findsNWidgets(whatsapp ? 3 : 2));
          expect(tester.takeException(), isNull);
          await tester.tap(find.byIcon(Icons.save_alt));
          await tester.pumpAndSettle();
          expect(selected, ExportChoice.save);
        });
      }
    }
  }
  for (final entry in <(IconData, ExportChoice)>[
    (Icons.chat_outlined, ExportChoice.whatsapp),
    (Icons.save_alt, ExportChoice.save),
    (Icons.share_outlined, ExportChoice.share),
  ]) {
    testWidgets('selecting ${entry.$2} returns its action', (tester) async {
      ExportChoice? selected;
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: Builder(builder: (context) => TextButton(
          onPressed: () async { selected = await showExportChoice(context, title: 'PDF', whatsapp: true); },
          child: const Text('Open')))),
      ));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(entry.$1));
      await tester.pumpAndSettle();
      expect(selected, entry.$2);
    });
  }

  testWidgets('cancelling returns null', (tester) async {
    ExportChoice? selected = ExportChoice.save;
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Builder(builder: (context) => TextButton(
        onPressed: () async { selected = await showExportChoice(context, title: 'Backup'); },
        child: const Text('Open')))),
    ));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(selected, isNull);
  });

}
