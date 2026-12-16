import 'package:byaj_book/ui/motion.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/theme.dart';
import '../../ui/format.dart';
import '../../ui/widgets.dart';
import '../history/history_page.dart';
import 'loan_form_page.dart';
import 'payment_form_page.dart';
import 'person_ledger_page.dart';

/// Home ledger: summary cards, search, filters and the list of people.
class LedgerPage extends ConsumerWidget {
  const LedgerPage({super.key});

  void _addSomething(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final hasLoans =
        (ref.read(loansStreamProvider).valueOrNull ?? const []).isNotEmpty;
    showByajSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.account_balance_wallet_outlined),
              title: Text(l10n.addLoan),
              onTap: () {
                Navigator.pop(sheetContext);
                Navigator.push(
                  context,
                  ByajPageRoute<void>(
                    builder: (_) => const LoanFormPage(),
                  ),
                );
              },
            ),
            if (hasLoans)
              ListTile(
                leading: const Icon(Icons.payments_outlined),
                title: Text(l10n.addPayment),
                onTap: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    ByajPageRoute<void>(
                      builder: (_) => const PaymentFormPage(),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final visible = ref.watch(visiblePersonSummariesProvider);
    final home = ref.watch(homeSummaryProvider);
    final query = ref.watch(ledgerQueryProvider);
    final computation = ref.watch(loanSnapshotsProvider);
    final personsAsync = ref.watch(personsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          PopupMenuButton<PersonSort>(
            tooltip: l10n.sortPeople,
            icon: const Icon(Icons.sort),
            initialValue: ref.watch(personSortProvider),
            onSelected: (sort) => ref.read(personSortProvider.notifier).state = sort,
            itemBuilder: (context) => [
              for (final option in PersonSort.values)
                CheckedPopupMenuItem<PersonSort>(
                  value: option,
                  checked: option == ref.watch(personSortProvider),
                  child: Text(switch (option) {
                    PersonSort.nameAsc => l10n.sortNameAsc,
                    PersonSort.nameDesc => l10n.sortNameDesc,
                    PersonSort.dateNewest => l10n.sortDateNewest,
                    PersonSort.dateOldest => l10n.sortDateOldest,
                    PersonSort.payableHigh => l10n.sortPayableHigh,
                    PersonSort.payableLow => l10n.sortPayableLow,
                    PersonSort.principalHigh => l10n.sortPrincipalHigh,
                    PersonSort.principalLow => l10n.sortPrincipalLow,
                  }),
                ),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(98),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) => ref
                      .read(ledgerQueryProvider.notifier)
                      .state = query.copyWith(search: value),
                  decoration: InputDecoration(
                    hintText: l10n.searchPeople,
                    prefixIcon: const Icon(Icons.search, size: 20),
                    suffixIcon: query.search.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () => ref
                                .read(ledgerQueryProvider.notifier)
                                .state = query.copyWith(search: ''),
                          ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 40,
                  child: Row(children: [
                    Expanded(child: Align(alignment: Alignment.centerLeft, child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        for (final filter in LedgerFilter.values)
                          Padding(padding: const EdgeInsets.only(right: 6), child: FilterChip(
                            label: Text(switch (filter) {
                              LedgerFilter.all => l10n.filterAll,
                              LedgerFilter.active => l10n.active,
                              LedgerFilter.settled => l10n.filterSettled,
                            }),
                            selected: query.filter == filter,
                            onSelected: (_) => ref.read(ledgerQueryProvider.notifier).state = query.copyWith(filter: filter),
                          )),
                      ]),
                    ))),
                    TextButton.icon(
                      onPressed: () => Navigator.push(context, ByajPageRoute<void>(builder: (_) => const HistoryPage())),
                      icon: const Icon(Icons.history, size: 18),
                      label: Text(l10n.tabHistory),
                      style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 6), minimumSize: Size.zero),
                    ),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: MotionPressable(child: FloatingActionButton.extended(
        onPressed: () => _addSomething(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.addLoan),
      )),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: SummaryCard(
              title: l10n.totalLent,
              amountPaise: home.lent.finalPaise,
              locale: locale,
              accent: palette.lend,
              icon: Icons.arrow_upward,
              subtitle: '${l10n.loansCount(home.lent.loanCount)} · '
                  '${l10n.principal}: ${formatMoney(home.lent.principalPaise, locale: locale)} · '
                  '${l10n.totalInterest}: ${formatMoney(home.lent.interestPaise, locale: locale)}',
            ),
          ),
          if (computation.invalid.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.warning_amber, size: 16, color: palette.warning),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      l10n.invalidLoanWarning(computation.invalid.length),
                      style:
                          ByajTypography.caption.copyWith(color: palette.warning),
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: personsAsync.when(
              loading: () => const LoadingState(),
              error: (error, _) => ErrorState(message: error.toString()),
              data: (_) => visible.isEmpty
                  ? EmptyState(
                      icon: Icons.people_outline,
                      message: query.search.isEmpty &&
                              query.filter == LedgerFilter.all
                          ? l10n.noPeopleYet
                          : l10n.noResults,
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: visible.length,
                      itemBuilder: (context, index) =>
                          StaggeredFadeSlide(index: index, child: _PersonTile(summary: visible[index])),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

String _initial(String name) {
  final trimmed = name.trim();
  return trimmed.isEmpty ? '?' : trimmed.substring(0, 1).toUpperCase();
}

class _PersonTile extends ConsumerWidget {
  const _PersonTile({required this.summary});

  final PersonSummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final accent = palette.lend;

    return MotionPressable(child: LedgerCard(
      onTap: () => Navigator.push(
        context,
        ByajPageRoute<void>(
          builder: (_) => PersonLedgerPage(personId: summary.person.id),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Hero(tag: 'person-avatar-${summary.person.id}', child: CircleAvatar(
                radius: 16,
                backgroundColor: accent.withValues(alpha: 0.12),
                child: Text(
                  _initial(summary.person.name),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              )),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(summary.person.name, style: ByajTypography.title),
                    Text(
                      summary.settledLoanCount > 0 && summary.activeLoanCount == 0
                          ? l10n.settled
                          : l10n.loansCount(
                              summary.activeLoanCount,
                            ),
                      style: ByajTypography.caption,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  MoneyText(
                    summary.lend.finalPaise,
                    locale: locale,
                    color: accent,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ));
  }
}
