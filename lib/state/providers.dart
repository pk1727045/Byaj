/// Riverpod wiring.
///
/// Balances are *derived*, never stored: `loanSnapshotsProvider` recomputes every
/// snapshot from the loan rows and their non-deleted payments. Riverpod caches
/// the result and only re-runs it when the underlying streams emit, which is what
/// keeps scrolling at 60fps without a stored-balance column to go stale.
library;

import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/data/mappers.dart';
import 'package:byaj_book/data/person_snapshots.dart';
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/loan_calculator.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/validation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final repositoryProvider = Provider<LedgerRepository>(
  (ref) => LedgerRepository(ref.watch(databaseProvider)),
);

/// Today, as a date-only value. Overridable in tests.
final todayProvider = Provider<DateTime>(
  (ref) => dateOnlyFrom(DateTime.now()),
);

final personsStreamProvider = StreamProvider<List<PersonRow>>(
  (ref) => ref.watch(repositoryProvider).watchPersons(),
);

final loansStreamProvider = StreamProvider<List<LoanRow>>(
  (ref) => ref.watch(repositoryProvider).watchLoans().map(
        (rows) => rows.where((row) => row.direction == LoanDirection.lend.wireName).toList(),
      ),
);

final paymentsStreamProvider = StreamProvider<List<PaymentRow>>(
  (ref) => ref.watch(repositoryProvider).watchPayments(),
);

final logsStreamProvider = StreamProvider<List<TransactionLogRow>>(
  (ref) => ref.watch(repositoryProvider).watchLogs(),
);

/// Saved calculator results, newest first.
final calculatorHistoryStreamProvider =
    StreamProvider<List<CalculatorHistoryRow>>(
  (ref) => ref.watch(repositoryProvider).watchCalculatorHistory(),
);

final paymentsByLoanProvider = Provider<Map<int, List<PaymentRow>>>((ref) {
  final payments = ref.watch(paymentsStreamProvider).valueOrNull ?? const [];
  final grouped = <int, List<PaymentRow>>{};
  for (final payment in payments) {
    final loanId = payment.loanId;
    if (loanId != null) grouped.putIfAbsent(loanId, () => []).add(payment);
  }
  for (final list in grouped.values) {
    list.sort((a, b) => a.id.compareTo(b.id));
  }
  return grouped;
});

final loansByPersonProvider = Provider<Map<int, List<LoanRow>>>((ref) {
  final loans = ref.watch(loansStreamProvider).valueOrNull ?? const [];
  final grouped = <int, List<LoanRow>>{};
  for (final loan in loans) {
    grouped.putIfAbsent(loan.personId, () => []).add(loan);
  }
  return grouped;
});

final personsByIdProvider = Provider<Map<int, PersonRow>>((ref) {
  final persons = ref.watch(personsStreamProvider).valueOrNull ?? const [];
  return {for (final person in persons) person.id: person};
});

/// The result of deriving every loan's live state in one pass.
class LedgerComputation {
  const LedgerComputation({required this.snapshots, required this.invalid});

  final Map<int, LoanSnapshot> snapshots;

  /// Loans whose stored data could not be run through the engine. Shown as a
  /// warning rather than silently dropped, so a corrupt row is never mistaken
  /// for a zero balance.
  final Map<int, String> invalid;
}

final loanSnapshotsProvider = Provider<LedgerComputation>((ref) {
  final loans = ref.watch(loansStreamProvider).valueOrNull ?? const [];
  final paymentsByLoan = ref.watch(paymentsByLoanProvider);
  final today = ref.watch(todayProvider);
  const calculator = LoanCalculator();

  final snapshots = <int, LoanSnapshot>{};
  final invalid = <int, String>{};
  final grouped = <int, List<LoanRow>>{};
  for (final loan in loans) {
    grouped.putIfAbsent(loan.personId, () => []).add(loan);
  }
  final payments = ref.watch(paymentsStreamProvider).valueOrNull ?? const <PaymentRow>[];
  for (final entry in grouped.entries) {
    final active = entry.value.where((l) => l.status == LoanStatus.active.wireName).toList();
    final activeIds = active.map((l) => l.id).toSet();
    final relevant = payments.where((p) => p.personId == entry.key &&
        (p.loanId == null || activeIds.contains(p.loanId))).map(paymentRowToSpec).toList();
    try {
      snapshots.addAll(personLoanSnapshots(loans: active.map(loanRowToSpec).toList(),
          payments: relevant, asOfDate: today));
    } on Object catch (error) {
      for (final loan in active) { invalid[loan.id] = error.toString(); }
    }
    for (final loan in entry.value.where((l) => l.status == LoanStatus.settled.wireName)) {
      try {
        snapshots[loan.id] = calculator.compute(loan: loanRowToSpec(loan),
          payments: (paymentsByLoan[loan.id] ?? const <PaymentRow>[]).map(paymentRowToSpec),
          asOfDate: today);
      } on DomainException catch (error) {
        invalid[loan.id] = error.code.name;
      }
    }
  }
  return LedgerComputation(snapshots: snapshots, invalid: invalid);
});

final loanSnapshotProvider =
    Provider.family<LoanSnapshot?, int>((ref, loanId) {
  return ref.watch(loanSnapshotsProvider).snapshots[loanId];
});

/// Aggregated figures for one direction across a set of loans.
class DirectionTotal {
  const DirectionTotal({
    this.principalPaise = 0,
    this.interestPaise = 0,
    this.loanCount = 0,
  });

  final int principalPaise;
  final int interestPaise;
  final int loanCount;

  int get finalPaise => principalPaise + interestPaise;

  DirectionTotal operator +(DirectionTotal other) => DirectionTotal(
        principalPaise: principalPaise + other.principalPaise,
        interestPaise: interestPaise + other.interestPaise,
        loanCount: loanCount + other.loanCount,
      );

  static const DirectionTotal zero = DirectionTotal();
}

DirectionTotal _sumDirection(
  Iterable<LoanRow> loans,
  Map<int, LoanSnapshot> snapshots,
  LoanDirection direction, {
  bool includeSettled = false,
}) {
  var total = DirectionTotal.zero;
  for (final loan in loans) {
    if (loan.direction != direction.wireName) {
      continue;
    }
    if (!includeSettled && loan.status == LoanStatus.settled.wireName) {
      continue;
    }
    final snapshot = snapshots[loan.id];
    if (snapshot == null) {
      continue;
    }
    total = total +
        DirectionTotal(
          principalPaise: snapshot.principalPaise,
          interestPaise: snapshot.totalInterestOwedPaise,
          loanCount: 1,
        );
  }
  return total;
}

/// Per-person figures for the ledger list and the person header.
class PersonSummary {
  const PersonSummary({
    required this.person,
    required this.lend,
    required this.borrow,
    required this.activeLoanCount,
    required this.settledLoanCount,
  });

  final PersonRow person;
  final DirectionTotal lend;
  final DirectionTotal borrow;

  /// Positive when the user is owed money, negative when the user owes.
  int get netPaise => lend.finalPaise - borrow.finalPaise;

  final int activeLoanCount;
  final int settledLoanCount;

  bool get isNetLent => netPaise > 0;
  bool get isNetBorrowed => netPaise < 0;
}

final personSummariesProvider = Provider<List<PersonSummary>>((ref) {
  final persons = ref.watch(personsStreamProvider).valueOrNull ?? const [];
  final loansByPerson = ref.watch(loansByPersonProvider);
  final computation = ref.watch(loanSnapshotsProvider);

  final summaries = <PersonSummary>[];
  for (final person in persons) {
    final loans = loansByPerson[person.id] ?? const <LoanRow>[];
    summaries.add(
      PersonSummary(
        person: person,
        lend: _sumDirection(loans, computation.snapshots, LoanDirection.lend),
        borrow: _sumDirection(loans, computation.snapshots, LoanDirection.borrow),
        activeLoanCount: loans
            .where((loan) => loan.status != LoanStatus.settled.wireName)
            .length,
        settledLoanCount: loans
            .where((loan) => loan.status == LoanStatus.settled.wireName)
            .length,
      ),
    );
  }
  return summaries;
});

final personSummaryProvider =
    Provider.family<PersonSummary?, int>((ref, personId) {
  final summaries = ref.watch(personSummariesProvider);
  for (final summary in summaries) {
    if (summary.person.id == personId) {
      return summary;
    }
  }
  return null;
});

/// The three cards on the Home screen: active loans only, settled excluded.
class HomeSummary {
  const HomeSummary({required this.lent, required this.borrowed});

  final DirectionTotal lent;
  final DirectionTotal borrowed;

  int get netPaise => lent.finalPaise - borrowed.finalPaise;

  bool get isNetLent => netPaise > 0;
  bool get isNetBorrowed => netPaise < 0;
}

final homeSummaryProvider = Provider<HomeSummary>((ref) {
  final loans = ref.watch(loansStreamProvider).valueOrNull ?? const [];
  final computation = ref.watch(loanSnapshotsProvider);
  return HomeSummary(
    lent: _sumDirection(loans, computation.snapshots, LoanDirection.lend),
    borrowed: _sumDirection(loans, computation.snapshots, LoanDirection.borrow),
  );
});

/// Re-reads every provider a backup restore can have changed.
///
/// The Drift streams would emit on their own once the restore transaction
/// commits, but a restore also swaps the *identity* of every row, so the derived
/// snapshot cache is invalidated explicitly rather than left to notice. Calling
/// this is what lets the ledger, the history feed and the calculator history all
/// show the restored book without restarting the app.
///
/// Preferences are applied separately by `SettingsController`, after the
/// database transaction has committed, so a rolled-back restore cannot leave the
/// theme or language from a file that was never written.
void refreshAfterRestore(WidgetRef ref) {
  ref.invalidate(personsStreamProvider);
  ref.invalidate(loansStreamProvider);
  ref.invalidate(paymentsStreamProvider);
  ref.invalidate(logsStreamProvider);
  ref.invalidate(calculatorHistoryStreamProvider);
  ref.invalidate(loanSnapshotsProvider);
}

// ------------------------------------------------------------- list filters

enum LedgerFilter { all, active, settled }

class LedgerQuery {
  const LedgerQuery({this.search = '', this.filter = LedgerFilter.all});

  final String search;
  final LedgerFilter filter;

  LedgerQuery copyWith({String? search, LedgerFilter? filter}) => LedgerQuery(
        search: search ?? this.search,
        filter: filter ?? this.filter,
      );
}

final ledgerQueryProvider = StateProvider<LedgerQuery>(
  (ref) => const LedgerQuery(),
);

enum PersonSort { nameAsc, nameDesc, dateNewest, dateOldest, payableHigh, payableLow, principalHigh, principalLow }

final personSortProvider = StateProvider<PersonSort>((ref) => PersonSort.nameAsc);

/// Sort a copy, with missing loan dates last in either direction and stable ties.
List<PersonSummary> sortPersonSummaries(
  Iterable<PersonSummary> source,
  Map<int, List<LoanRow>> loansByPerson,
  PersonSort sort,
) {
  String? dateFor(PersonSummary person) {
    final loans = loansByPerson[person.person.id] ?? const <LoanRow>[];
    final active = loans.where((loan) => loan.status == LoanStatus.active.wireName).toList();
    final selected = active.isNotEmpty ? active : loans;
    if (selected.isEmpty) return null;
    return selected.map((loan) => loan.startDate).reduce((a, b) => a.compareTo(b) > 0 ? a : b);
  }
  final result = source.toList();
  result.sort((a, b) {
    var comparison = 0;
    switch (sort) {
      case PersonSort.nameAsc:
      case PersonSort.nameDesc:
        comparison = a.person.name.toLowerCase().compareTo(b.person.name.toLowerCase());
        if (sort == PersonSort.nameDesc) comparison = -comparison;
      case PersonSort.dateNewest:
      case PersonSort.dateOldest:
        final left = dateFor(a);
        final right = dateFor(b);
        if (left == null && right != null) return 1;
        if (right == null && left != null) return -1;
        if (left != null && right != null) {
          comparison = left.compareTo(right);
          if (sort == PersonSort.dateNewest) comparison = -comparison;
        }
      case PersonSort.payableHigh:
      case PersonSort.payableLow:
        comparison = a.lend.finalPaise.compareTo(b.lend.finalPaise);
        if (sort == PersonSort.payableHigh) comparison = -comparison;
      case PersonSort.principalHigh:
      case PersonSort.principalLow:
        comparison = a.lend.principalPaise.compareTo(b.lend.principalPaise);
        if (sort == PersonSort.principalHigh) comparison = -comparison;
    }
    if (comparison != 0) return comparison;
    final name = a.person.name.toLowerCase().compareTo(b.person.name.toLowerCase());
    return name != 0 ? name : a.person.id.compareTo(b.person.id);
  });
  return result;
}

final visiblePersonSummariesProvider = Provider<List<PersonSummary>>((ref) {
  final query = ref.watch(ledgerQueryProvider);
  final summaries = ref.watch(personSummariesProvider);
  final needle = query.search.trim().toLowerCase();

  final filtered = summaries.where((summary) {
    switch (query.filter) {
      case LedgerFilter.active:
        if (summary.activeLoanCount == 0) {
          return false;
        }
      case LedgerFilter.settled:
        if (summary.settledLoanCount == 0) {
          return false;
        }
      case LedgerFilter.all:
        break;
    }
    if (needle.isEmpty) {
      return true;
    }
    final name = summary.person.name.toLowerCase();
    final phone = (summary.person.phone ?? '').toLowerCase();
    return name.contains(needle) || phone.contains(needle);
  }).toList();
  return sortPersonSummaries(filtered, ref.watch(loansByPersonProvider), ref.watch(personSortProvider));
});

/// Payments of one loan in the deterministic order the engine replays them in.
final loanPaymentsProvider =
    Provider.family<List<PaymentSpec>, int>((ref, loanId) {
  final loans = ref.watch(loansStreamProvider).valueOrNull ?? const <LoanRow>[];
  final loan = loans.where((l) => l.id == loanId).firstOrNull;
  if (loan == null || loan.status == LoanStatus.settled.wireName) {
    final rows = ref.watch(paymentsByLoanProvider)[loanId] ?? const <PaymentRow>[];
    return LoanValidation.effectivePayments(rows.map(paymentRowToSpec));
  }
  final applied = ref.watch(loanSnapshotProvider(loanId))?.paymentsApplied ?? const <PaymentApplication>[];
  final amounts = {for (final p in applied) p.paymentId: p.amountPaise};
  final rows = ref.watch(paymentsStreamProvider).valueOrNull ?? const <PaymentRow>[];
  return LoanValidation.effectivePayments(rows.where((p) => amounts.containsKey(p.id))
      .map((p) => paymentRowToSpec(p).copyWith(amountPaise: amounts[p.id]!)));
});
