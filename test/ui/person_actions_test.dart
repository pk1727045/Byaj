import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/features/ledger/person_ledger_page.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import '../memory_secure_store.dart';

void main() {
  late AppDatabase db;
  late PersonRow person;
  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    person = await LedgerRepository(db).createPerson(name: 'Ravi', phone: '9876543210', notes: 'note');
  });
  tearDown(() async => db.close());
  testWidgets('person menu and action chooser have the requested options', (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        repositoryProvider.overrideWithValue(LedgerRepository(db)),
        personsStreamProvider.overrideWith((ref) => Stream.value([person])),
        loansStreamProvider.overrideWith((ref) => Stream.value([])),
        paymentsStreamProvider.overrideWith((ref) => Stream.value([])),
        logsStreamProvider.overrideWith((ref) => Stream.value([])),
        secureStorageProvider.overrideWithValue(MemorySecureStore()),
      ],
      child: MaterialApp(
        localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
        supportedLocales: AppLocalizations.supportedLocales,
        home: PersonLedgerPage(personId: person.id),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.picture_as_pdf_outlined), findsNothing);
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();
    expect(find.text('Edit profile'), findsOneWidget);
    expect(find.text('Delete person'), findsOneWidget);
    expect(find.text('Add loan'), findsNothing);
    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();
    expect(find.text('9876543210'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Add loan'), findsOneWidget);
    expect(find.text('Add payment'), findsOneWidget);
    await tester.tap(find.text('Add payment'));
    await tester.pump();
    expect(find.text('No active loans for this person'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
