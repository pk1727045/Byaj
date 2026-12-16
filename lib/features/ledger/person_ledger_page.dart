import 'package:byaj_book/ui/motion.dart';
import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/export/pdf_export.dart';
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/features/emi/emi_page.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/services/contact_handoff.dart';
import 'package:byaj_book/services/file_share.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/state/lock_controller.dart';
import 'package:byaj_book/ui/phone_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/format.dart';
import '../../ui/export_choice.dart';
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
  bool _sharingStatement = false;

  Future<void> _confirmDelete(PersonRow person) async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final repository = ref.read(repositoryProvider);
    final today = ref.read(todayProvider);
    final confirmed = await showByajDialog<bool>(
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

  Future<void> _addPayment() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final saved = await Navigator.push<bool>(
      context,
      ByajPageRoute<bool>(builder: (_) => PaymentFormPage(personId: widget.personId)),
    );
    if (saved == true) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.paymentSaved)));
    }
  }

  Future<void> _editProfile(PersonRow person) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(repositoryProvider);
    final name = TextEditingController(text: person.name);
    final phone = TextEditingController(text: normalizePhoneDigits(person.phone));
    final notes = TextEditingController(text: person.notes ?? '');
    final formKey = GlobalKey<FormState>();
    try {
      final saved = await showByajDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.editProfile),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextFormField(controller: name, decoration: InputDecoration(labelText: l10n.personName),
                  validator: (value) => (value ?? '').trim().isEmpty ? l10n.errorPersonNameEmpty : null),
              TextFormField(controller: phone, decoration: InputDecoration(labelText: l10n.phone),
                  keyboardType: TextInputType.phone, inputFormatters: phoneFormatters(),
                  validator: (value) => phoneValidationError(value, errorMessage: l10n.errorPhoneLength)),
              TextFormField(controller: notes, decoration: InputDecoration(labelText: l10n.notes), maxLines: 2),
            ])),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.cancel)),
            FilledButton(onPressed: () {
              if (formKey.currentState!.validate()) Navigator.pop(dialogContext, true);
            }, child: Text(l10n.save)),
          ],
        ),
      );
      if (saved == true) {
        await repository.updatePerson(personId: person.id, name: name.text, phone: phone.text, notes: notes.text);
      }
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
    } finally {
      name.dispose();
      phone.dispose();
      notes.dispose();
    }
  }

  void _chooseAction(List<LoanRow> active) {
    final l10n = AppLocalizations.of(context);
    showByajSheet<void>(context: context, builder: (sheetContext) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(leading: const Icon(Icons.account_balance_wallet_outlined), title: Text(l10n.addLoan),
          onTap: () {
            Navigator.pop(sheetContext);
            Navigator.push(context, ByajPageRoute<void>(
              builder: (_) => LoanFormPage(personId: widget.personId)));
          }),
        ListTile(leading: const Icon(Icons.payments_outlined), title: Text(l10n.addPayment),
          onTap: () {
            Navigator.pop(sheetContext);
            if (active.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.noActivePersonLoans)));
            } else {
              _addPayment();
            }
          }),
      ]),
    ));
  }

  Future<void> _shareStatement({
    required PersonRow person,
    required List<LoanRow> loans,
    required Map<int, LoanSnapshot> snapshots,
    required List<TransactionLogRow> logs,
    required String locale,
    required String appTitle,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final lock = ref.read(lockControllerProvider.notifier);
    final normalized = normalizePhoneDigits(person.phone);
    final number = normalized.length == 10 ? '91$normalized' : null;
    if (_sharingStatement) return;
    setState(() => _sharingStatement = true);
    try {
      final choice = await showExportChoice(context,
        title: l10n.pdfStatement,
        detail: '${person.name}\n${number == null ? l10n.sharePickContact : normalized}',
        whatsapp: true);
      if (choice == null) return;
    lock.beginHandoff();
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
        person: StatementPerson(name: person.name, phone: person.phone, notes: person.notes),
        entries: entries,
        events: [
          for (final log in logs.reversed)
            if (log.direction == LoanDirection.lend.wireName)
              StatementEvent(
                date: parseDateKey(log.eventDate),
                type: LogType.fromWire(log.type),
                label: LogTile.typeLabel(LogType.fromWire(log.type), l10n),
                amountPaise: log.amountPaise,
                note: log.note,
              ),
        ],
        locale: locale,
        appTitle: appTitle,
      );
      final fileName = statementFileName(person.name, DateTime.now());
      if (choice == ExportChoice.save) {
        final saved = await FileSharer.saveBytesToDeviceStorage(
          bytes: bytes, fileName: fileName, mimeType: 'application/pdf');
        if (saved) messenger.showSnackBar(SnackBar(content: Text(l10n.savedPhoneStorage)));
      } else if (choice == ExportChoice.share) {
        await FileSharer.shareBytes(bytes: bytes, fileName: fileName,
          mimeType: 'application/pdf', subject: appTitle);
      } else {
        await FileSharer.shareWhatsAppPdf(bytes: bytes, fileName: fileName,
          number: number, subject: appTitle);
      }
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.saveFileFailed)));
    } finally {
      lock.endHandoff();
    }
    } finally {
      if (mounted) setState(() => _sharingStatement = false);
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

    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          Hero(tag: 'person-avatar-${person.id}', child: CircleAvatar(radius: 16,
            backgroundColor: palette.lend.withValues(alpha: 0.12),
            child: Text(person.name.trim().isEmpty ? '?' : person.name.trim().substring(0, 1).toUpperCase(),
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: palette.lend)))),
          const SizedBox(width: 10), Expanded(child: Text(person.name, overflow: TextOverflow.ellipsis)),
        ]),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') {
                _confirmDelete(person);
              } else if (value == 'edit') {
                _editProfile(person);
              }
            },
            itemBuilder: (menuContext) => [
              PopupMenuItem(value: 'edit', child: Text(l10n.editProfile)),
              PopupMenuItem(value: 'delete', child: Text(l10n.deletePerson)),
            ],
          ),
        ],
      ),
      floatingActionButton: MotionPressable(child: FloatingActionButton(
        heroTag: 'person-${widget.personId}',
        onPressed: () => _chooseAction(active),
        child: const Icon(Icons.add),
      )),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 88),
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(children: [
                    Expanded(child: MotionPressable(child: OutlinedButton.icon(
                      onPressed: canCall ? () => ContactHandoff.call(phone) : null,
                      icon: const Icon(Icons.call, size: 18), label: Text(l10n.call)))),
                    const SizedBox(width: 8),
                    Expanded(child: MotionPressable(child: OutlinedButton.icon(
                      onPressed: _sharingStatement ? null : () => _shareStatement(
                        person: person, loans: loans, snapshots: computation.snapshots,
                        logs: logs.where((log) => log.personId == widget.personId).toList(),
                        locale: locale, appTitle: l10n.appTitle),
                      icon: _sharingStatement ? const ByajCanvasLoader(size: 18) : const Icon(Icons.chat_outlined, size: 18), label: Text(l10n.whatsapp)))),
                  ]),
                ),
                _DirectionBlock(
                  title: l10n.totalPayable,
                  total: summary?.lend ?? DirectionTotal.zero,
                  locale: locale,
                  color: palette.lend,
                  isLend: true,
                  principalLabel: l10n.principal,
                  interestLabel: l10n.totalInterest,
                  finalLabel: l10n.totalPayable,
                ),
                Row(children: [
                  Expanded(child: MotionPressable(child: FilledButton.icon(
                    onPressed: active.isEmpty ? null : _addPayment,
                    icon: const Icon(Icons.payments_outlined, size: 18),
                    label: Text(l10n.addPayment, maxLines: 1, overflow: TextOverflow.ellipsis)))),
                  const SizedBox(width: 8),
                  Expanded(child: MotionPressable(child: OutlinedButton.icon(
                    onPressed: () => Navigator.push(context, ByajPageRoute<void>(
                      builder: (_) => EmiPage(personId: widget.personId))),
                    icon: const Icon(Icons.calculate_outlined, size: 18),
                    label: Text(l10n.emiPlan, maxLines: 1, overflow: TextOverflow.ellipsis)))),
                ]),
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
            for (var i = 0; i < active.length; i++)
              StaggeredFadeSlide(index: i, child: MotionPressable(child: LoanTile(row: active[i], snapshot: computation.snapshots[active[i].id]))),
          if (settled.isNotEmpty) ...[
            ExpandableHeader(
              label: '${l10n.settledLoans} (${settled.length})',
              expanded: _showSettled,
              onTap: () => setState(() => _showSettled = !_showSettled),
            ),
            AnimatedSize(duration: ByajMotion.duration(context, ByajMotion.standard), alignment: Alignment.topCenter,
              curve: ByajMotion.ease, child: _showSettled
                ? Column(children: [for (final row in settled) MotionPressable(child: LoanTile(row: row, snapshot: computation.snapshots[row.id]))])
                : const SizedBox(width: double.infinity)),
          ],
          ExpandableHeader(
            label: l10n.tabHistory,
            expanded: _showHistory,
            onTap: () => setState(() => _showHistory = !_showHistory),
          ),
          AnimatedSize(duration: ByajMotion.duration(context, ByajMotion.standard), curve: ByajMotion.ease,
            alignment: Alignment.topCenter, child: _showHistory
              ? Column(children: [for (final log in personLogs) LogTile(log: log, onDelete: () => confirmDeleteHistoryEntry(context, ref, log))])
              : const SizedBox(width: double.infinity)),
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
            value: formatMoney(total.principalPaise, locale: locale), amountPaise: total.principalPaise, locale: locale,
          ),
          LabeledValue(
            label: interestLabel,
            value: formatMoney(total.interestPaise, locale: locale), amountPaise: total.interestPaise, locale: locale,
          ),
          LabeledValue(
            label: finalLabel,
            value: formatMoney(total.finalPaise, locale: locale), amountPaise: total.finalPaise, locale: locale,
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
            MicroAnimatedIcon(turns: expanded ? .25 : 0, icon: const Icon(Icons.chevron_right)),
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
/// Payments are entered at person level, not from individual loan cards.
class LoanTile extends ConsumerWidget {
  const LoanTile({super.key, required this.row, this.snapshot});

  final LoanRow row;
  final LoanSnapshot? snapshot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final color = palette.lend;
    final isActive = row.status != LoanStatus.settled.wireName;

    return LedgerCard(
      onTap: () => Navigator.push(
        context,
        ByajPageRoute<void>(builder: (_) => LoanDetailPage(loanId: row.id)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  rateLabel(row.rateScaled, row.rateMode),
                  style: ByajTypography.caption,
                ),
              ),
              if (isActive) ...[
                IconButton(
                  tooltip: l10n.editLoan,
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: () => Navigator.push(context, ByajPageRoute<void>(
                      builder: (_) => LoanFormPage(loanId: row.id))),
                ),
                IconButton(
                  tooltip: l10n.deleteLoan,
                  icon: Icon(Icons.delete_outline, size: 20, color: palette.borrow),
                  onPressed: () async {
                    final repository = ref.read(repositoryProvider);
                    final today = ref.read(todayProvider);
                    final messenger = ScaffoldMessenger.of(context);
                    final confirmed = await showByajDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(
                      title: Text(l10n.deleteLoan),
                      content: Text(l10n.deleteLoanConfirm(
                        formatMoney(row.originalPrincipalPaise, locale: locale),
                        formatDate(parseDateKey(row.startDate), locale: locale))),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.cancel)),
                        FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(l10n.delete)),
                      ],
                    ));
                    if (confirmed == true) {
                      try {
                        await repository.deleteLoan(loanId: row.id, today: today);
                      } catch (_) {
                        messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
                      }
                    }
                  },
                ),
              ],
            ],
          ),
          Text('${l10n.startDate}: ${formatDate(parseDateKey(row.startDate), locale: locale)}',
            style: ByajTypography.caption),
          if (snapshot != null && snapshot!.interestDueFromDate != parseDateKey(row.startDate)) ...[
            Text(
              '${l10n.interestDueFrom}: ${formatDate(snapshot!.interestDueFromDate, locale: locale)} '
              '(${formatElapsed(snapshot!.interestDueElapsed)})',
              style: ByajTypography.caption,
            ),
          ],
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
