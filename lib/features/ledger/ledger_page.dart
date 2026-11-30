import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/format.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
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
    showModalBottomSheet<void>(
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
                  MaterialPageRoute<void>(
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
                    MaterialPageRoute<void>(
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
    final summariesAsync = ref.watch(personSummariesProvider);
    final visible = ref.watch(visiblePersonSummariesProvider);
    final home = ref.watch(homeSummaryProvider);
    final query = ref.watch(ledgerQueryProvider);
    final computation = ref.watch(loanSnapshotsProvider);
    final personsAsync = ref.watch(personsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(92),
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
                  height: 34,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final filter in LedgerFilter.values)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: FilterChip(
                            label: Text(switch (filter) {
                              LedgerFilter.all => l10n.filterAll,
                              LedgerFilter.lend => l10n.filterLend,
                              LedgerFilter.borrow => l10n.filterBorrow,
                              LedgerFilter.settled => l10n.filterSettled,
                            }),
                            selected: query.filter == filter,
                            onSelected: (_) => ref
                                .read(ledgerQueryProvider.notifier)
                                .state = query.copyWith(filter: filter),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addSomething(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.addLoan),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    title: l10n.totalLent,
                    amountPaise: home.lent.finalPaise,
                    locale: locale,
                    accent: ByajColors.lend,
                    icon: Icons.arrow_upward,
                    subtitle: l10n.loansCount(home.lent.loanCount),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SummaryCard(
                    title: l10n.totalBorrowed,
                    amountPaise: home.borrowed.finalPaise,
                    locale: locale,
                    accent: ByajColors.borrow,
                    icon: Icons.arrow_downward,
                    subtitle: l10n.loansCount(home.borrowed.loanCount),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: SummaryCard(
              title: l10n.netPosition,
              amountPaise: home.netPaise.abs(),
              locale: locale,
              accent: home.isNetBorrowed ? ByajColors.borrow : ByajColors.lend,
              icon: home.isNetBorrowed
                  ? Icons.arrow_downward
                  : Icons.arrow_upward,
              subtitle: home.netPaise == 0
                  ? l10n.netClear
                  : (home.isNetBorrowed ? l10n.netYouOwe : l10n.netToYou),
            ),
          ),
          if (computation.invalid.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber,
                      size: 16, color: ByajColors.warning),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      l10n.invalidLoanWarning(computation.invalid.length),
                      style: ByajTypography.caption
                          .copyWith(color: ByajColors.warning),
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
                          _PersonTile(summary: visible[index]),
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
    final accent = summary.isNetBorrowed
        ? ByajColors.borrow
        : (summary.isNetLent ? ByajColors.lend : ByajColors.neutral);

    return LedgerCard(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => PersonLedgerPage(personId: summary.person.id),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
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
              ),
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
                              summary.activeLoanCount + summary.settledLoanCount,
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
                    summary.netPaise.abs(),
                    locale: locale,
                    color: accent,
                  ),
                  Text(
                    summary.netPaise == 0
                        ? l10n.netClear
                        : (summary.isNetBorrowed
                            ? l10n.netYouOwe
                            : l10n.netToYou),
                    style: ByajTypography.caption,
                  ),
                ],
              ),
            ],
          ),
          if (summary.lend.loanCount > 0 || summary.borrow.loanCount > 0) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                if (summary.lend.loanCount > 0)
                  Expanded(
                    child: _MiniStat(
                      label: l10n.lend,
                      paise: summary.lend.finalPaise,
                      locale: locale,
                      color: ByajColors.lend,
                    ),
                  ),
                if (summary.borrow.loanCount > 0)
                  Expanded(
                    child: _MiniStat(
                      label: l10n.borrow,
                      paise: summary.borrow.finalPaise,
                      locale: locale,
                      color: ByajColors.borrow,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.label,
    required this.paise,
    required this.locale,
    required this.color,
  });

  final String label;
  final int paise;
  final String locale;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,
              style: ByajTypography.caption.copyWith(color: color)),
          const SizedBox(width: 6),
          MoneyText(
            paise,
            locale: locale,
            decimals: false,
            style: ByajTypography.amountSmall.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
