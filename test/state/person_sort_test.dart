import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all person sort orders, active dates and missing dates', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = LedgerRepository(db);
    final a = await repo.createPerson(name: 'Amit');
    final b = await repo.createPerson(name: 'bina');
    final c = await repo.createPerson(name: 'नवीन');
    final now = DateTime.utc(2025, 1, 1);
    Future<LoanRow> loan(PersonRow person, DateTime date) => repo.createLoan(
      personId: person.id, direction: LoanDirection.lend, originalPrincipalPaise: 100000,
      startDate: date, interest: const InterestSpec(rateScaled: 0),
      rounding: RoundingMode.none, today: now);
    final first = await loan(a, DateTime.utc(2024, 1, 1));
    final second = await loan(b, DateTime.utc(2024, 6, 1));
    PersonSummary summary(PersonRow p, int principal, int interest) => PersonSummary(
      person: p, lend: DirectionTotal(principalPaise: principal, interestPaise: interest, loanCount: principal == 0 ? 0 : 1),
      borrow: DirectionTotal.zero, activeLoanCount: principal == 0 ? 0 : 1, settledLoanCount: 0);
    final people = [summary(c, 0, 0), summary(b, 20, 20), summary(a, 30, 0)];
    final loans = {a.id: [first], b.id: [second]};
    List<int> ids(PersonSort sort) => sortPersonSummaries(people, loans, sort).map((p) => p.person.id).toList();
    expect(ids(PersonSort.nameAsc), [a.id, b.id, c.id]);
    expect(ids(PersonSort.nameDesc), [c.id, b.id, a.id]);
    expect(ids(PersonSort.dateNewest), [b.id, a.id, c.id]);
    expect(ids(PersonSort.dateOldest), [a.id, b.id, c.id]);
    expect(ids(PersonSort.payableHigh), [b.id, a.id, c.id]);
    expect(ids(PersonSort.payableLow), [c.id, a.id, b.id]);
    expect(ids(PersonSort.principalHigh), [a.id, b.id, c.id]);
    expect(ids(PersonSort.principalLow), [c.id, b.id, a.id]);
  });
}
