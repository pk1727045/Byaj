import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/ui/motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/format.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// Saved calculator results, newest first.
///
/// This screen is a scratch pad, not part of the ledger: every row is a figure
/// the user once asked about, stored on its own with no foreign key to a person,
/// loan or payment. Deleting one - or all of them - therefore cannot move a
/// balance, and the confirmation wording says so.
///
/// Popping with a [CalculatorHistoryRow] is how "tap to load it back" works: the
/// calculator refills its fields from the row and this screen closes.
class CalculatorHistoryPage extends ConsumerWidget {
  const CalculatorHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final history = ref.watch(calculatorHistoryStreamProvider);
    final rows = history.valueOrNull ?? const <CalculatorHistoryRow>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.calcHistory),
        actions: [
          // Offered only when there is something to clear, so an empty list has
          // no destructive action sitting in its corner.
          if (rows.isNotEmpty)
            IconButton(
              tooltip: l10n.deleteAll,
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: () => _deleteAll(context, ref, rows.length),
            ),
        ],
      ),
      body: history.when(
        loading: () => const LoadingState(),
        error: (error, _) => ErrorState(message: '$error'),
        data: (entries) => entries.isEmpty
            ? EmptyState(
                icon: Icons.history,
                message: '${l10n.calcHistoryEmpty}\n${l10n.calcHistoryHint}',
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
                itemCount: entries.length,
                separatorBuilder: (itemContext, index) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) => _CalculationTile(
                  row: entries[index],
                  onDelete: () => _deleteOne(context, ref, entries[index]),
                ),
              ),
      ),
    );
  }

  Future<void> _deleteOne(
    BuildContext context,
    WidgetRef ref,
    CalculatorHistoryRow row,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(repositoryProvider);
    final confirmed = await _confirm(
      context,
      title: l10n.deleteCalculationTitle,
      body: l10n.deleteCalculationBody,
    );
    if (confirmed != true) {
      return;
    }
    await repository.deleteCalculation(row.id);
    messenger.showSnackBar(SnackBar(content: Text(l10n.calculationDeleted)));
  }

  Future<void> _deleteAll(BuildContext context, WidgetRef ref, int count) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(repositoryProvider);
    final confirmed = await _confirm(
      context,
      title: l10n.deleteAllCalculationsTitle,
      body: l10n.deleteAllCalculationsBody(count),
    );
    if (confirmed != true) {
      return;
    }
    await repository.deleteAllCalculations();
    messenger.showSnackBar(SnackBar(content: Text(l10n.calculationsCleared)));
  }

  Future<bool?> _confirm(
    BuildContext context, {
    required String title,
    required String body,
  }) {
    final l10n = AppLocalizations.of(context);
    return showByajDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: ByajPalette.of(dialogContext).borrow,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }
}

class _CalculationTile extends StatelessWidget {
  const _CalculationTile({required this.row, required this.onDelete});

  final CalculatorHistoryRow row;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final annual = row.rateMode == RateMode.annualPercent.wireName;
    final savedAt =
        DateTime.fromMillisecondsSinceEpoch(row.createdAtMs, isUtc: true);

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        // Tapping the card hands the row back to the calculator; the delete
        // button is a separate hit target inside it.
        onTap: () => Navigator.pop(context, row),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 6, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      formatMoney(row.principalPaise, locale: locale),
                      style: ByajTypography.title,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.delete,
                    icon: Icon(
                      Icons.delete_outline,
                      color: palette.borrow,
                      size: 22,
                    ),
                    onPressed: onDelete,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LabeledValue(
                      label: l10n.rate,
                      value: '${rateToInputString(row.rateScaled)}% '
                          '${annual ? l10n.annualPercent : l10n.monthlyRupees}',
                    ),
                    LabeledValue(
                      label: l10n.givenDate,
                      value: _showDate(row.givenDate, locale),
                    ),
                    LabeledValue(
                      label: l10n.returnDate,
                      value: _showDate(row.returnDate, locale),
                    ),
                    LabeledValue(
                      label: l10n.calcDurationLabel,
                      value: l10n.calcDuration(
                        row.durationYears,
                        row.durationMonths,
                        row.durationDays,
                      ),
                    ),
                    LabeledValue(
                      label: l10n.totalInterest,
                      value: formatMoney(row.interestPaise, locale: locale),
                    ),
                    LabeledValue(
                      label: l10n.totalAmount,
                      value: formatMoney(row.totalPaise, locale: locale),
                      emphasize: true,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formatTimestamp(savedAt, locale: locale),
                      style: ByajTypography.caption,
                    ),
                    Text(
                      l10n.loadCalculation,
                      style: ByajTypography.caption
                          .copyWith(color: palette.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The stored `YYYY-MM-DD` key, shown through the app's date formatter so it
  /// matches every other date on screen.
  ///
  /// A key this table wrote is always valid; the fallback exists so a hand-edited
  /// row shows its raw value rather than taking the list down.
  static String _showDate(String dateKey, String locale) {
    try {
      return formatDate(parseDateKey(dateKey), locale: locale);
    } on FormatException {
      return dateKey;
    }
  }
}
