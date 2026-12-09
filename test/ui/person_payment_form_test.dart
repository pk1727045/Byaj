import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/features/ledger/payment_form_page.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('person payment has no loan picker and previews the combined split', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = LedgerRepository(db);
    final data = await tester.runAsync(() async {
      final person = await repo.createPerson(name: 'Ravi');
      final loans = <LoanRow>[];
      for (var i = 0; i < 2; i++) {
        loans.add(await repo.createLoan(personId: person.id, direction: LoanDirection.lend,
          originalPrincipalPaise: 10000, startDate: DateTime.utc(2020, i + 1, 1),
          interest: const InterestSpec(rateScaled: 0), rounding: RoundingMode.none,
          today: DateTime.utc(2024, 1, 1)));
      }
      return (person, loans);
    });
    await tester.pumpWidget(ProviderScope(overrides: [
      repositoryProvider.overrideWithValue(repo),
      personsStreamProvider.overrideWith((ref) => Stream.value([data!.$1])),
      loansStreamProvider.overrideWith((ref) => Stream.value(data!.$2)),
      paymentsStreamProvider.overrideWith((ref) => Stream.value([])),
      logsStreamProvider.overrideWith((ref) => Stream.value([])),
    ], child: MaterialApp(
      localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
      supportedLocales: AppLocalizations.supportedLocales,
      home: PaymentFormPage(personId: data!.$1.id),
    )));
    await tester.pumpAndSettle();
    expect(find.text('Ravi'), findsOneWidget);
    expect(find.text('Select loan'), findsNothing);
    await tester.enterText(find.byType(TextFormField).first, '50');
    await tester.pump();
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.textContaining('to interest'), findsOneWidget);
    expect(find.textContaining('50.00 to principal'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
