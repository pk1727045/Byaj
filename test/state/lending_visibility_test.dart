import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('legacy borrowing stays in SQLite but is excluded from the lending stream', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repository = LedgerRepository(db);
    final now = DateTime.utc(2024, 1, 1);
    final person = await repository.createPerson(name: 'Ravi');
    for (final direction in [LoanDirection.lend, LoanDirection.borrow]) {
      await repository.createLoan(
        personId: person.id, direction: direction,
        originalPrincipalPaise: 100000,
        startDate: now, interest: const InterestSpec(rateScaled: 0),
        rounding: RoundingMode.none, today: now,
      );
    }
    final container = ProviderContainer(overrides: [
      repositoryProvider.overrideWithValue(repository),
      todayProvider.overrideWithValue(now),
    ]);
    addTearDown(container.dispose);
    final visible = await container.read(loansStreamProvider.future);
    expect(visible.length, 1);
    expect(visible.single.direction, LoanDirection.lend.wireName);
    final allStored = await db.select(db.loans).get();
    expect(allStored.length, 2);
    expect(allStored.map((loan) => loan.direction), contains(LoanDirection.borrow.wireName));
    expect(container.read(homeSummaryProvider).lent.principalPaise, 100000);
  });
}
