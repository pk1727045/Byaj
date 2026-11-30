import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/export/pdf_export.dart';
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/services/contact_handoff.dart';
import 'package:byaj_book/services/file_share.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/format.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../history/history_page.dart';
import 'loan_detail_page.dart';
import 'loan_form_page.dart';
import 'payment_form_page.dart';

/// One person's complete ledger: summary, active loans, settled loans, history.
class PersonLedgerPage extends ConsumerStatefulWidget {
  const PersonLedgerPage({super.key, required this.personId});

  final int personId;

  @override
  ConsumerState<PersonLedgerPage> createState() => _PersonLedgerPageState();
}

class _PersonLedgerPageState extends ConsumerState<PersonLedgerPage> {
  bool _showSettled = false;
  bool _showHistory = false;

  Future<void> _confirmDelete(PersonRow person) async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final repository = ref.read(repositoryProvider);
    final today = ref.read(todayProvider);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deletePersonTitle(person.name)),
        content: Text(l10n.deletePersonBody),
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
    if (confirmed == true) {
      await repository.deletePerson(personId: widget.personId, today: today);
      navigator.pop();
    }
  }

  Future<void> _addPayment(int? loanId) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(builder: (_) => PaymentFormPage(loanId: loanId)),
    );
    if (saved == true) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.paymentSaved)));
    }
  }

  Future<void> _shareStatement({
    required PersonRow person,
    required List<LoanRow> loans,
    required Map<int, LoanSnapshot> snapshots,
    required int netPaise,
    required String locale,
    required String appTitle,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final entries = <({StatementLoan loan, LoanSnapshot snapshot})>[];
    for (final row in loans) {
      final snapshot = snapshots[row.id];
      if (snapshot == null) {
        continue;
      }
      entries.add((
        loan: statementLoanFromRow(row),
        snapshot: snapshot,
      ));
    }
    try {
      final bytes = await PdfExporter.personStatement(
        person: StatementPerson(name: person.name, phone: person.phone),
        entries: entries,
        netPaise: netPaise,
        locale: locale,
        appTitle: appTitle,
      );
      await FileSharer.shareBytes(
        bytes: bytes,
        fileName: 'byaj-${person.name.replaceAll(RegExp(r'[^A-Za-z0-9]'), '-')}.pdf',
        mimeType: 'application/pdf',
        subject: appTitle,
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final summary = ref.watch(personSummaryProvider(widget.personId));
    final person = ref.watch(personsByIdProvider)[widget.personId];
    final loans =
        ref.watch(loansByPersonProvider)[widget.personId] ?? const <LoanRow>[];
    final computation = ref.watch(loanSnapshotsProvider);
    final logs = ref.watch(logsStreamProvider).valueOrNull ?? const [];

    if (person == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyState(icon: Icons.person_off, message: l10n.noResults),
      );
    }

    final active =
        loans.where((row) => row.status != LoanStatus.settled.wireName).toList();
    final settled =
        loans.where((row) => row.status == LoanStatus.settled.wireName).toList();
    final personLogs =
        logs.where((log) => log.personId == widget.personId).take(30).toList();
    final phone = person.phone;
    final canCall = ContactHandoff.telUri(phone) != null;
    final canWhatsApp = ContactHandoff.whatsappUri(phone) != null;
    final net = summary?.netPaise ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(person.name),
        actions: [
          IconButton(
            tooltip: l10n.sharePersonStatement,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: () => _shareStatement(
              person: person,
              loans: loans,
              snapshots: computation.snapshots,
              netPaise: net,
              locale: locale,
              appTitle: l10n.appTitle,
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') {
                _confirmDelete(person);
              } else if (value == 'addLoan') {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => LoanFormPage(personId: widget.personId),
                  ),
                );
              }
            },
            itemBuilder: (menuContext) => [
              PopupMenuItem(value: 'addLoan', child: Text(l10n.addLoan)),
              PopupMenuItem(value: 'delete', child: Text(l10n.deletePerson)),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'person-${widget.personId}',
        onPressed: () => _addPayment(active.isNotEmpty ? active.first.id : null),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 88),
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                if (phone != null && phone.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed:
                                canCall ? () => ContactHandoff.call(phone) : null,
                            icon: const Icon(Icons.call, size: 18),
                            label: Text(l10n.call),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: canWhatsApp
                                ? () => ContactHandoff.openWhatsApp(phone)
                                : null,
                            icon: const Icon(Icons.chat_outlined, size: 18),
                            label: Text(l10n.whatsapp),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(l10n.noPhone, style: ByajTypography.caption),
                  ),
                _DirectionBlock(
                  title: l10n.lend,
                  total: summary?.lend ?? DirectionTotal.zero,
                  locale: locale,
                  color: palette.lend,
                  isLend: true,
                  principalLabel: l10n.principal,
                  interestLabel: l10n.totalInterest,
                  finalLabel: l10n.totalPayable,
                ),
                _DirectionBlock(
                  title: l10n.borrow,
                  total: summary?.borrow ?? DirectionTotal.zero,
                  locale: locale,
                  color: palette.borrow,
                  isLend: false,
                  principalLabel: l10n.principal,
                  interestLabel: l10n.totalInterest,
                  finalLabel: l10n.totalPayable,
                ),
                SummaryCard(
                  title: l10n.netPosition,
                  amountPaise: net.abs(),
                  locale: locale,
                  accent: palette.net(net),
                  subtitle: net == 0
                      ? l10n.netClear
                      : (net < 0 ? l10n.netYouOwe : l10n.netToYou),
                ),
              ],
            ),
          ),
          SectionHeader(label: l10n.activeLoans),
          if (active.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l10n.noResults, style: ByajTypography.caption),
            )
          else
            for (final row in active)
              LoanTile(row: row, snapshot: computation.snapshots[row.id]),
          if (settled.isNotEmpty) ...[
            ExpandableHeader(
              label: '${l10n.settledLoans} (${settled.length})',
              expanded: _showSettled,
              onTap: () => setState(() => _showSettled = !_showSettled),
            ),
            if (_showSettled)
              for (final row in settled)
                LoanTile(row: row, snapshot: computation.snapshots[row.id]),
          ],
          ExpandableHeader(
            label: l10n.tabHistory,
            expanded: _showHistory,
            onTap: () => setState(() => _showHistory = !_showHistory),
          ),
          if (_showHistory)
            for (final log in personLogs) LogTile(log: log),
        ],
      ),
    );
  }
}

class _DirectionBlock extends StatelessWidget {
  const _DirectionBlock({
    required this.title,
    required this.total,
    required this.locale,
    required this.color,
    required this.isLend,
    required this.principalLabel,
    required this.interestLabel,
    required this.finalLabel,
  });

  final String title;
  final DirectionTotal total;
  final String locale;
  final Color color;
  final String principalLabel;
  final String interestLabel;
  final String finalLabel;

  /// Which way the arrow points, decided by the block's direction rather than
  /// by comparing a colour - colour comparison breaks once themes differ.
  final bool isLend;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ByajPalette.of(context).card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isLend ? Icons.arrow_upward : Icons.arrow_downward,
                size: 14,
                color: color,
              ),
              const SizedBox(width: 5),
              Text(title,
                  style: ByajTypography.caption.copyWith(color: color)),
              const Spacer(),
              Text('${total.loanCount}', style: ByajTypography.caption),
            ],
          ),
          const SizedBox(height: 4),
          LabeledValue(
            label: principalLabel,
            value: formatMoney(total.principalPaise, locale: locale),
          ),
          LabeledValue(
            label: interestLabel,
            value: formatMoney(total.interestPaise, locale: locale),
          ),
          LabeledValue(
            label: finalLabel,
            value: formatMoney(total.finalPaise, locale: locale),
            emphasize: true,
            valueColor: color,
          ),
        ],
      ),
    );
  }
}

/// Shared by the person screen and the PDF exporter.
StatementLoan statementLoanFromRow(LoanRow row) => StatementLoan(
      direction: LoanDirection.fromWire(row.direction),
      originalPrincipalPaise: row.originalPrincipalPaise,
      rateScaled: row.rateScaled,
      rateMode: RateMode.fromWire(row.rateMode),
      startDate: parseDateKey(row.startDate),
      isSettled: row.status == LoanStatus.settled.wireName,
      settledDate:
          row.settledDate == null ? null : parseDateKey(row.settledDate!),
      notes: row.notes,
    );

class ExpandableHeader extends StatelessWidget {
  const ExpandableHeader({
    super.key,
    required this.label,
    required this.expanded,
    required this.onTap,
  });

  final String label;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(expanded ? Icons.expand_more : Icons.chevron_right),
            const SizedBox(width: 4),
            Text(label, style: ByajTypography.title),
          ],
        ),
      ),
    );
  }
}

/// One loan as a card. Used by the person ledger.
///
/// Active loans carry their own **Add Payment** button so a partial payment
/// takes two taps and never needs the loan picker; settled loans do not.
class LoanTile extends ConsumerWidget {
  const LoanTile({super.key, required this.row, this.snapshot});

  final LoanRow row;
  final LoanSnapshot? snapshot;

  Future<void> _addPayment(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => PaymentFormPage(loanId: row.id),
      ),
    );
    if (saved == true) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.paymentSaved)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final direction = LoanDirection.fromWire(row.direction);
    final color =
        direction == LoanDirection.lend ? palette.lend : palette.borrow;
    final isActive = row.status != LoanStatus.settled.wireName;

    return LedgerCard(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute<void>(builder: (_) => LoanDetailPage(loanId: row.id)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DirectionBadge(direction: direction, compact: true),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  rateLabel(row.rateScaled, row.rateMode),
                  style: ByajTypography.caption,
                ),
              ),
              Text(
                formatDate(parseDateKey(row.startDate), locale: locale),
                style: ByajTypography.caption,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _Stat(
                  label: l10n.principal,
                  paise: snapshot?.principalPaise ?? row.originalPrincipalPaise,
                  locale: locale,
                ),
              ),
              Expanded(
                child: _Stat(
                  label: l10n.totalInterest,
                  paise: snapshot?.totalInterestOwedPaise ?? 0,
                  locale: locale,
                ),
              ),
              Expanded(
                child: _Stat(
                  label: l10n.totalPayable,
                  paise: snapshot?.totalPayablePaise ??
                      row.originalPrincipalPaise,
                  locale: locale,
                  color: color,
                  alignEnd: true,
                ),
              ),
            ],
          ),
          if (isActive) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _addPayment(context),
                icon: const Icon(Icons.payments_outlined, size: 18),
                label: Text(l10n.addPayment),
                style: OutlinedButton.styleFrom(
                  foregroundColor: color,
                  minimumSize: const Size(0, 42),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.paise,
    required this.locale,
    this.color,
    this.alignEnd = false,
  });

  final String label;
  final int paise;
  final String locale;
  final Color? color;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label, style: ByajTypography.caption),
        MoneyText(
          paise,
          locale: locale,
          color: color,
          style: ByajTypography.amountSmall,
        ),
      ],
    );
  }
}

/// `2% p.m.` / `12% p.a.` from the stored scaled rate.
String rateLabel(int rateScaled, String rateModeWire) =>
    '${rateToInputString(rateScaled)}% '
    '${rateModeWire == RateMode.annualPercent.wireName ? 'p.a.' : 'p.m.'}';
