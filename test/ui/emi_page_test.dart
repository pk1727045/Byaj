import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/features/emi/emi_page.dart';
import 'package:byaj_book/features/ledger/person_ledger_page.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:byaj_book/ui/app_shell.dart';
import 'package:byaj_book/ui/motion.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import '../memory_secure_store.dart';

const _delegates = [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate];

void main() {
  testWidgets('calculator mode switches without losing simple calculator', (tester) async {
    await tester.pumpWidget(ProviderScope(overrides: [
      personsStreamProvider.overrideWith((ref) => Stream.value([])),
      loansStreamProvider.overrideWith((ref) => Stream.value([])),
      paymentsStreamProvider.overrideWith((ref) => Stream.value([])),
      secureStorageProvider.overrideWithValue(MemorySecureStore()),
    ], child: MaterialApp(localizationsDelegates: _delegates,
      supportedLocales: AppLocalizations.supportedLocales, home: const AppShell())));
    await tester.pumpAndSettle();
    expect(find.text('Simple Interest'), findsOneWidget);
    await tester.tap(find.text('EMI').first);
    await tester.pumpAndSettle();
    expect(find.byType(EmiPage), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Your monthly EMI'), 350, scrollable: find.byType(Scrollable).first);
    expect(find.text('Your monthly EMI'), findsOneWidget);
    await tester.tap(find.text('Simple Interest'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Calculation history'), findsOneWidget);
  });

  testWidgets('out of range loan input keeps slider safe at 360dp', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(ProviderScope(overrides: [secureStorageProvider.overrideWithValue(MemorySecureStore())],
      child: MaterialApp(localizationsDelegates: _delegates, supportedLocales: AppLocalizations.supportedLocales,
        home: const EmiPage())));
    await tester.pumpAndSettle();
    final field = find.byType(TextField).at(1);
    await tester.enterText(field, '5000');
    await tester.pumpAndSettle();
    expect(tester.widget<Slider>(find.byType(Slider).first).value, 10000);
    await tester.enterText(field, '20000000');
    await tester.pumpAndSettle();
    expect(tester.widget<Slider>(find.byType(Slider).first).value, 10000000);
    expect(tester.takeException(), isNull);
  });

  testWidgets('rate comparison updates rate and schedule switches views', (tester) async {
    await tester.pumpWidget(ProviderScope(overrides: [secureStorageProvider.overrideWithValue(MemorySecureStore())],
      child: MaterialApp(localizationsDelegates: _delegates, supportedLocales: AppLocalizations.supportedLocales,
        home: const EmiPage())));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Rate comparison'), 350, scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('1.25% / per month'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Interest rate'), -350, scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField).at(2)).controller!.text, '1.25');
    await tester.scrollUntilVisible(find.text('Amortization schedule'), 350, scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Monthly').last);
    await tester.pumpAndSettle();
    expect(find.text('Opening'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('yearly schedule and formula expand safely at 360dp', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(overrides: [secureStorageProvider.overrideWithValue(MemorySecureStore())],
      child: MaterialApp(localizationsDelegates: _delegates, supportedLocales: AppLocalizations.supportedLocales,
        home: const EmiPage())));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Amortization schedule'), 300, scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    final firstYear = find.byType(ByajExpansion).first;
    await tester.ensureVisible(firstYear);
    await tester.tap(find.descendant(of: firstYear, matching: find.byType(ListTile)).first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Loan paid:'), findsOneWidget);
    await tester.tap(find.descendant(of: firstYear, matching: find.byType(ListTile)).first);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('How EMI is calculated'), 300, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('How EMI is calculated'));
    await tester.pumpAndSettle();
    expect(find.text('Combined EMI = loan EMI + extra amount ÷ months'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('person plan pre-fills and reset never changes ledger', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = LedgerRepository(db);
    final today = DateTime.utc(2020, 1, 1);
    final values = await tester.runAsync(() async {
      final person = await repo.createPerson(name: 'Ravi');
      final loan = await repo.createLoan(personId: person.id, direction: LoanDirection.lend,
        originalPrincipalPaise: 2000000, startDate: today, interest: const InterestSpec(rateScaled: 30000),
        rounding: RoundingMode.none, today: today);
      return (person, loan);
    });
    await tester.pumpWidget(ProviderScope(overrides: [
      repositoryProvider.overrideWithValue(repo), todayProvider.overrideWithValue(today),
      personsStreamProvider.overrideWith((ref) => Stream.value([values!.$1])),
      loansStreamProvider.overrideWith((ref) => Stream.value([values!.$2])),
      paymentsStreamProvider.overrideWith((ref) => Stream.value([])),
      logsStreamProvider.overrideWith((ref) => Stream.value([])),
      secureStorageProvider.overrideWithValue(MemorySecureStore()),
    ], child: MaterialApp(localizationsDelegates: _delegates, supportedLocales: AppLocalizations.supportedLocales,
      home: PersonLedgerPage(personId: values!.$1.id))));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('History'), 250, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('EMI Plan'), -250, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('EMI Plan'));
    await tester.pumpAndSettle();
    expect(find.byType(EmiPage), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField).at(1)).controller!.text, '20,000');
    await tester.enterText(find.byType(TextField).at(1), '5000');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Reset'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField).at(1)).controller!.text, '20,000');
    expect(tester.takeException(), isNull);
    final rows = await tester.runAsync(() => db.select(db.loans).get());
    expect(rows!.single.originalPrincipalPaise, 2000000);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
