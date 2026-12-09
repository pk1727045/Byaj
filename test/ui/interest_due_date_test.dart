import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/features/ledger/loan_detail_page.dart';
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
  testWidgets('person card and loan detail display the replayed due date', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = LedgerRepository(db);
    final today = DateTime.utc(2020, 3, 1);
    final data = await tester.runAsync(() async {
      final person = await repo.createPerson(name: 'Ravi');
      final loan = await repo.createLoan(personId: person.id, direction: LoanDirection.lend,
        originalPrincipalPaise: 10000, startDate: DateTime.utc(2020, 1, 1),
        interest: const InterestSpec(rateScaled: 10000), rounding: RoundingMode.none, today: today);
      final id = await repo.addPersonPayment(personId: person.id, date: DateTime.utc(2020, 2, 1),
        amountPaise: 100, today: today);
      final payments = await db.select(db.payments).get();
      return (person, loan, id, payments);
    });
    final person = data!.$1;
    final loan = data.$2;
    Widget view({required bool detail, required List<PaymentRow> payments}) => ProviderScope(
      key: ValueKey('$detail-${payments.length}'),
      overrides: [
        repositoryProvider.overrideWithValue(repo),
        todayProvider.overrideWithValue(today),
        personsStreamProvider.overrideWith((ref) => Stream.value([person])),
        loansStreamProvider.overrideWith((ref) => Stream.value([loan])),
        paymentsStreamProvider.overrideWith((ref) => Stream.value(payments)),
        logsStreamProvider.overrideWith((ref) => Stream.value([])),
        secureStorageProvider.overrideWithValue(MemorySecureStore()),
      ],
      child: MaterialApp(
        localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
        supportedLocales: AppLocalizations.supportedLocales,
        home: detail ? LoanDetailPage(loanId: loan.id) : PersonLedgerPage(personId: person.id),
      ),
    );
    await tester.pumpWidget(view(detail: false, payments: data.$4));
    await tester.pumpAndSettle();
    expect(find.textContaining('Interest due from: 01/02/2020 (1 mth)'), findsOneWidget);
    expect(find.textContaining('01/01/2020'), findsOneWidget);
    await tester.pumpWidget(view(detail: true, payments: data.$4));
    await tester.pumpAndSettle();
    expect(find.text('Interest due from'), findsOneWidget);
    expect(find.textContaining('01/02/2020'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(() async => repo.deletePayment(paymentId: data.$3, today: today));
    final remaining = await tester.runAsync(() => db.select(db.payments).get());
    await tester.pumpWidget(view(detail: false, payments: remaining!));
    await tester.pumpAndSettle();
    expect(find.textContaining('Interest due from:'), findsNothing);
    expect(find.textContaining('01/01/2020'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
