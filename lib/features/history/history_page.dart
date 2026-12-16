import 'package:byaj_book/ui/motion.dart';
import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/export/csv_export.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/services/file_share.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/format.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// Global append-only history, newest first, with filters and export.
class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  String _search = '';
  int? _personId;
  LogType? _type;
  DateTimeRange? _dateRange;

  Future<void> _deleteEntry(TransactionLogRow log) =>
      confirmDeleteHistoryEntry(context, ref, log);

  /// Clears the audit trail without changing loans or payments.
  Future<void> _deleteAll(int count) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(repositoryProvider);
    final confirmed = await showByajDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteAllHistoryTitle),
        content: Text(l10n.deleteAllHistoryBody(count)),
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
            child: Text(l10n.deleteAll),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    await repository.deleteAllLogs();
    messenger.showSnackBar(SnackBar(content: Text(l10n.historyCleared)));
  }

  Future<void> _exportCsv(List<TransactionLogRow> logs) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await FileSharer.shareText(
        content: historyCsv(logs),
        fileName: 'byaj-history-${DateTime.now().millisecondsSinceEpoch}.csv',
        mimeType: 'text/csv',
        subject: l10n.tabHistory,
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final logsAsync = ref.watch(logsStreamProvider);
    final persons = ref.watch(personsByIdProvider);

    final logs = logsAsync.valueOrNull ?? const <TransactionLogRow>[];
    final needle = _search.trim().toLowerCase();
    final visible = logs.where((log) {
      if (_personId != null && log.personId != _personId) {
        return false;
      }
      if (_type != null && log.type != _type!.wireName) {
        return false;
      }
      if (_dateRange != null) {
        final date = parseDateKey(log.eventDate);
        final day = DateTime(date.year, date.month, date.day);
        if (day.isBefore(_dateRange!.start) || day.isAfter(_dateRange!.end)) {
          return false;
        }
      }
      if (needle.isEmpty) {
        return true;
      }
      // Amounts are matched on their digits, so `1,00,000` and `100000` find
      // the same rows. Matching the rendered string instead would make the
      // result depend on where the commas happen to fall.
      final amountDigits = amountSearchDigits(needle);
      final matchesAmount = amountDigits.isNotEmpty &&
          (log.amountPaise.toString().contains(amountDigits) ||
              amountSearchDigits(
                formatRupeesOnly(log.amountPaise, locale: locale),
              ).contains(amountDigits));
      return log.personNameSnapshot.toLowerCase().contains(needle) ||
          matchesAmount;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabHistory),
        actions: [
          IconButton(
            tooltip: l10n.exportCsv,
            icon: const Icon(Icons.download_outlined),
            onPressed: visible.isEmpty ? null : () => _exportCsv(visible),
          ),
          IconButton(
            tooltip: l10n.deleteAll,
            icon: const Icon(Icons.delete_sweep_outlined),
            // Disabled rather than hidden when there is nothing to delete, so
            // the action does not jump around the AppBar.
            onPressed: logs.isEmpty ? null : () => _deleteAll(logs.length),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(88),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) => setState(() => _search = value),
                  decoration: InputDecoration(
                    hintText: l10n.searchPeople,
                    prefixIcon: const Icon(Icons.search, size: 20),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: Row(children: [
                    Expanded(child: DropdownButton<int?>(
                      isExpanded: true,
                      value: _personId,
                      hint: Text(l10n.allPeople, maxLines: 1, overflow: TextOverflow.ellipsis),
                      underline: const SizedBox.shrink(),
                      items: [
                        DropdownMenuItem<int?>(value: null, child: Text(l10n.allPeople, maxLines: 1, overflow: TextOverflow.ellipsis)),
                        for (final person in persons.values)
                          DropdownMenuItem<int?>(value: person.id, child: Text(person.name, maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ],
                      onChanged: (value) => setState(() => _personId = value),
                    )),
                    const SizedBox(width: 6),
                    Expanded(child: DropdownButton<LogType?>(
                      isExpanded: true,
                      value: _type,
                      hint: Text(l10n.allTypes, maxLines: 1, overflow: TextOverflow.ellipsis),
                      underline: const SizedBox.shrink(),
                      items: [
                        DropdownMenuItem<LogType?>(value: null, child: Text(l10n.allTypes, maxLines: 1, overflow: TextOverflow.ellipsis)),
                        for (final type in LogType.values)
                          DropdownMenuItem<LogType?>(value: type, child: Text(LogTile.typeLabel(type, l10n), maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ],
                      onChanged: (value) => setState(() => _type = value),
                    )),
                    const SizedBox(width: 6),
                    Expanded(child: Row(children: [
                      Expanded(child: TextButton(
                        style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4), minimumSize: Size.zero),
                        onPressed: () async {
                          final range = await showDateRangePicker(
                            context: context, firstDate: DateTime(1900), lastDate: DateTime(2200), initialDateRange: _dateRange);
                          if (range != null && mounted) setState(() => _dateRange = range);
                        },
                        child: Row(children: [
                          const Icon(Icons.date_range, size: 16),
                          const SizedBox(width: 3),
                          Expanded(child: Text(_dateRange == null ? l10n.historyDateRange :
                              '${_dateRange!.start.day.toString().padLeft(2, '0')}/${_dateRange!.start.month.toString().padLeft(2, '0')}–${_dateRange!.end.day.toString().padLeft(2, '0')}/${_dateRange!.end.month.toString().padLeft(2, '0')}',
                              maxLines: 1, overflow: TextOverflow.ellipsis)),
                        ]),
                      )),
                      if (_dateRange != null)
                        SizedBox(width: 26, child: IconButton(
                          padding: EdgeInsets.zero, constraints: const BoxConstraints(),
                          tooltip: l10n.clearDateRange,
                          onPressed: () => setState(() => _dateRange = null),
                          icon: const Icon(Icons.close, size: 16))),
                    ])),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
      body: logsAsync.when(
        loading: () => const LoadingState(),
        error: (error, _) => ErrorState(message: error.toString()),
        data: (_) => visible.isEmpty
            ? EmptyState(icon: Icons.history, message: l10n.noHistory)
            : ListView.builder(
                padding: const EdgeInsets.only(bottom: 24),
                itemCount: visible.length,
                itemBuilder: (context, index) => LogTile(
                  log: visible[index],
                  onDelete: () => _deleteEntry(visible[index]),
                ),
              ),
      ),
    );
  }
}

/// Shared destructive flow for global and per-person history.
Future<void> confirmDeleteHistoryEntry(
    BuildContext context, WidgetRef ref, TransactionLogRow log) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final repository = ref.read(repositoryProvider);
  final type = LogType.fromWire(log.type);
  final message = switch (type) {
    LogType.paymentAdded => l10n.historyDeletePayment,
    LogType.loanCreated => l10n.historyDeleteLoan,
    LogType.loanSettled => l10n.historyDeleteSettlement,
    _ => l10n.historyDeleteAudit,
  };
  final confirmed = await showByajDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(
    title: Text(l10n.deleteEntryTitle), content: Text(message), actions: [
      TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.cancel)),
      FilledButton(style: FilledButton.styleFrom(backgroundColor: ByajPalette.of(dialogContext).borrow),
          onPressed: () => Navigator.pop(dialogContext, true), child: Text(l10n.delete)),
    ],
  ));
  if (confirmed != true) return;
  try {
    await repository.deleteLog(log.id);
    messenger.showSnackBar(SnackBar(content: Text(l10n.entryDeleted)));
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.historyDeleteFailed)));
  }
}

/// One audit entry. Shared with the person ledger.
class LogTile extends StatelessWidget {
  const LogTile({super.key, required this.log, this.onDelete});

  final TransactionLogRow log;

  /// When set, a trash action is shown. Only the History tab sets it: the
  /// person ledger shows the same row read-only.
  final VoidCallback? onDelete;

  static String typeLabel(LogType type, AppLocalizations l10n) =>
      switch (type) {
        LogType.loanCreated => l10n.logLoanCreated,
        LogType.paymentAdded => l10n.logPaymentAdded,
        LogType.paymentEdited => l10n.logPaymentEdited,
        LogType.paymentDeleted => l10n.logPaymentDeleted,
        LogType.loanEdited => l10n.logLoanEdited,
        LogType.loanSettled => l10n.logLoanSettled,
        LogType.loanReopened => l10n.logLoanReopened,
        LogType.loanDeleted => l10n.logLoanDeleted,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final color = palette.eventColor(LogType.fromWire(log.type));

    return LedgerCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              switch (LogType.fromWire(log.type)) {
                LogType.loanCreated => Icons.add_circle_outline,
                LogType.paymentAdded => Icons.payments_outlined,
                LogType.paymentEdited => Icons.edit_outlined,
                LogType.paymentDeleted => Icons.delete_outline,
                LogType.loanEdited => Icons.tune,
                LogType.loanSettled => Icons.check_circle_outline,
                LogType.loanReopened => Icons.replay,
                LogType.loanDeleted => Icons.remove_circle_outline,
              },
              size: 18,
              color: color,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(log.personNameSnapshot, style: ByajTypography.title),
                Text(
                  '${typeLabel(LogType.fromWire(log.type), l10n)} \u00b7 '
                  '${formatDate(parseDateKey(log.eventDate), locale: locale)}',
                  style: ByajTypography.caption.copyWith(color: color),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.postBalances(
                    formatMoney(log.afterPrincipalPaise, locale: locale),
                    formatMoney(log.afterPendingInterestPaise, locale: locale),
                  ),
                  style: ByajTypography.caption,
                ),
                if (log.note != null)
                  Text(log.note!, style: ByajTypography.caption),
              ],
            ),
          ),
          const SizedBox(width: 8),
          MoneyText(
            log.amountPaise,
            locale: locale,
            color: color,
            style: ByajTypography.amountSmall,
          ),
          if (onDelete != null)
            IconButton(
              tooltip: l10n.deleteEntry,
              visualDensity: VisualDensity.compact,
              icon: Icon(Icons.delete_outline, size: 20, color: palette.muted),
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }
}
