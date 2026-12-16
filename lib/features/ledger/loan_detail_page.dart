import 'package:byaj_book/ui/motion.dart';
import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/export/pdf_export.dart';
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/services/file_share.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/format.dart';
import '../../ui/money_input.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'loan_form_page.dart';
import 'payment_form_page.dart';
import 'person_ledger_page.dart';

/// Full loan view: balances, the step-by-step audit ledger, and every action.
class LoanDetailPage extends ConsumerWidget {
  const LoanDetailPage({super.key, required this.loanId});

  final int loanId;

  Future<void> _settle(
    BuildContext context,
    WidgetRef ref,
    LoanSnapshot snapshot,
    String locale,
  ) async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final repository = ref.read(repositoryProvider);
    final today = ref.read(todayProvider);
    final messenger = ScaffoldMessenger.of(context);

    final result = await showDialog<({DateTime date, int? amount})>(
      context: context,
      builder: (dialogContext) => _SettleDialog(
        initialDate: today,
        suggestedAmount: snapshot.settlementDuePaise,
        locale: locale,
      ),
    );
    if (result == null) {
      return;
    }
    try {
      await repository.settleLoan(
        loanId: loanId,
        settledDate: result.date,
        finalPaymentPaise: result.amount,
        today: today,
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.settled)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
      return;
    }
    if (navigator.canPop()) {
      navigator.pop();
    }
  }

  /// Adds a payment pre-bound to this loan, then confirms it.
  Future<void> _addPayment(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final saved = await Navigator.push<bool>(
      context,
      ByajPageRoute<bool>(
        builder: (_) => PaymentFormPage(loanId: loanId),
      ),
    );
    if (saved == true) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.paymentSaved)));
    }
  }

  Future<void> _confirm(
    BuildContext context, {
    required String title,
    required String body,
    required Future<void> Function() action,
  }) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final ok = await showByajDialog<bool>(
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
    if (ok != true) {
      return;
    }
    try {
      await action();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
      return;
    }
    if (navigator.canPop()) {
      navigator.pop();
    }
  }

  Future<void> _shareStatement({
    required PersonRow? person,
    required LoanRow row,
    required LoanSnapshot snapshot,
    required String locale,
    required String appTitle,
  }) async {
    final bytes = await PdfExporter.loanStatement(
      person: StatementPerson(
        name: person?.name ?? '?',
        phone: person?.phone,
      ),
      loan: statementLoanFromRow(row),
      snapshot: snapshot,
      locale: locale,
      appTitle: appTitle,
    );
    await FileSharer.shareBytes(
      bytes: bytes,
      fileName: statementFileName(person?.name ?? '', DateTime.now()),
      mimeType: 'application/pdf',
      subject: appTitle,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final loans = ref.watch(loansStreamProvider).valueOrNull ?? const [];
    final snapshot = ref.watch(loanSnapshotProvider(loanId));
    final payments = ref.watch(loanPaymentsProvider(loanId));
    LoanRow? row;
    for (final candidate in loans) {
      if (candidate.id == loanId) {
        row = candidate;
        break;
      }
    }
    final person = row == null
        ? null
        : ref.watch(personsByIdProvider)[row.personId];

    if (row == null || snapshot == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyState(icon: Icons.receipt_long, message: l10n.noResults),
      );
    }

    final isSettled = row.status == LoanStatus.settled.wireName;
    final repository = ref.read(repositoryProvider);
    final today = ref.read(todayProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(person?.name ?? l10n.person),
        actions: [
          IconButton(
            tooltip: l10n.shareStatement,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: () => _shareStatement(
              person: person,
              row: row!,
              snapshot: snapshot,
              locale: locale,
              appTitle: l10n.appTitle,
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'edit':
                  Navigator.push(
                    context,
                    ByajPageRoute<void>(
                      builder: (_) => LoanFormPage(loanId: loanId),
                    ),
                  );
                case 'settle':
                  _settle(context, ref, snapshot, locale);
                case 'reopen':
                  repository.reopenLoan(loanId: loanId, today: today);
                case 'delete':
                  _confirm(
                    context,
                    title: l10n.deleteLoan,
                    body: l10n.deleteLoanBody,
                    action: () =>
                        repository.deleteLoan(loanId: loanId, today: today),
                  );
              }
            },
            itemBuilder: (menuContext) => [
              PopupMenuItem(value: 'edit', child: Text(l10n.editLoan)),
              if (!isSettled)
                PopupMenuItem(value: 'settle', child: Text(l10n.settleLoan))
              else
                PopupMenuItem(value: 'reopen', child: Text(l10n.reopenLoan)),
              PopupMenuItem(value: 'delete', child: Text(l10n.deleteLoan)),
            ],
          ),
        ],
      ),
      floatingActionButton: isSettled
          ? null
          : FloatingActionButton(
              heroTag: 'loan-$loanId',
              onPressed: () => _addPayment(context),
              child: const Icon(Icons.add),
            ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 88),
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const SizedBox(width: 8),
                    Text(
                      rateLabel(row.rateScaled, row.rateMode),
                      style: ByajTypography.caption,
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: isSettled
                            ? palette.neutralSurface
                            : palette.lendSurface,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isSettled ? l10n.settled : l10n.active,
                        style: ByajTypography.caption,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _InfoRow(
                  label: l10n.startDate,
                  value:
                      '${formatDate(snapshot.elapsed.startDate, locale: locale)}'
                      '  (${formatElapsed(snapshot.elapsed)})',
                ),
                if (snapshot.interestDueFromDate != parseDateKey(row.startDate))
                  _InfoRow(
                    label: l10n.interestDueFrom,
                    value: '${formatDate(snapshot.interestDueFromDate, locale: locale)}'
                        '  (${formatElapsed(snapshot.interestDueElapsed)})',
                  ),
                if (isSettled && row.settledDate != null)
                  _InfoRow(
                    label: l10n.settledDate,
                    value: formatDate(parseDateKey(row.settledDate!),
                        locale: locale),
                  ),
                const Divider(height: 20),
                LabeledValue(
                  label: l10n.originalPrincipal,
                  value: formatMoney(row.originalPrincipalPaise, locale: locale),
                ),
                LabeledValue(
                  label: l10n.currentPrincipal,
                  value: formatMoney(snapshot.principalPaise, locale: locale),
                ),
                LabeledValue(
                  label: l10n.pendingInterest,
                  value: formatMoney(snapshot.pendingInterestPaise,
                      locale: locale),
                ),
                LabeledValue(
                  label: l10n.accruedInterest,
                  value: formatMoney(snapshot.currentPeriodInterestPaise,
                      locale: locale),
                ),
                LabeledValue(
                  label: l10n.totalPayable,
                  value: formatMoney(snapshot.totalPayablePaise, locale: locale),
                  emphasize: true,
                  valueColor: palette.lend,
                ),
                if (snapshot.hasOverpayment) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.warning_amber,
                          size: 16, color: palette.warning),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${l10n.overpayment}: '
                          '${formatMoney(snapshot.totalOverpaymentPaise, locale: locale)}',
                          style: ByajTypography.caption
                              .copyWith(color: palette.warning),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          SectionHeader(label: l10n.auditLedger),
          for (final step in snapshot.steps)
            _StepTile(step: step, locale: locale, l10n: l10n),
          SectionHeader(label: l10n.tabHistory),
          if (payments.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l10n.noResults, style: ByajTypography.caption),
            )
          else
            for (final payment in payments)
              _PaymentTile(loanId: loanId, payment: payment, isSettled: isSettled),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label, style: ByajTypography.caption)),
          Text(value, style: ByajTypography.caption),
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({
    required this.step,
    required this.locale,
    required this.l10n,
  });

  final LedgerStep step;
  final String locale;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final isPayment = step.kind == LedgerStepKind.payment;
    final palette = ByajPalette.of(context);
    final accent = isPayment ? palette.muted : palette.warning;
    final description = switch (step.kind) {
      LedgerStepKind.accrual => step.period == null
          ? l10n.interestFor
          : '${l10n.interestFor} '
              '${l10n.elapsed(step.period!.years, step.period!.months, step.period!.days)}',
      LedgerStepKind.currentPeriod => l10n.currentPeriod,
      LedgerStepKind.payment =>
        '${l10n.payment} - ${step.payment!.allocationRule.wireName}',
    };

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: accent.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(formatDate(step.from, locale: locale),
                  style: ByajTypography.caption),
              const SizedBox(width: 8),
              Expanded(child: Text(description, style: ByajTypography.caption)),
              if (!isPayment)
                MoneyText(
                  step.interestPaise,
                  locale: locale,
                  style: ByajTypography.amountSmall,
                )
              else
                MoneyText(
                  step.payment!.amountPaise,
                  locale: locale,
                  color: palette.lend,
                  style: ByajTypography.amountSmall,
                ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${l10n.currentPrincipal} '
                  '${formatMoney(step.principalAfterPaise, locale: locale)}',
                  style: ByajTypography.caption,
                ),
              ),
              Expanded(
                child: Text(
                  '${l10n.pendingInterest} '
                  '${formatMoney(step.pendingInterestAfterPaise, locale: locale)}',
                  textAlign: TextAlign.end,
                  style: ByajTypography.caption,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PaymentTile extends ConsumerWidget {
  const _PaymentTile({
    required this.loanId,
    required this.payment,
    required this.isSettled,
  });

  final int loanId;
  final PaymentSpec payment;
  final bool isSettled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final repository = ref.read(repositoryProvider);
    final today = ref.read(todayProvider);
    final eventColor = ByajPalette.of(context).eventColor(LogType.paymentAdded);

    return LedgerCard(
      onTap: isSettled
          ? null
          : () async {
                final l10n2 = AppLocalizations.of(context);
                final messenger = ScaffoldMessenger.of(context);
                final saved = await Navigator.push<bool>(
                  context,
                  ByajPageRoute<bool>(
                    builder: (_) => PaymentFormPage(paymentId: payment.id),
                  ),
                );
                if (saved == true) {
                  messenger.showSnackBar(
                    SnackBar(content: Text(l10n2.paymentSaved)),
                  );
                }
              },
      child: Row(
        children: [
          Icon(Icons.payments_outlined, color: eventColor, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MoneyText(
                  payment.amountPaise,
                  locale: locale,
                  color: eventColor,
                  style: ByajTypography.amountSmall,
                ),
                Text(
                  '${formatDate(payment.date, locale: locale)} - '
                  '${payment.allocationRule.wireName}',
                  style: ByajTypography.caption.copyWith(color: eventColor),
                ),
                if (payment.note != null)
                  Text(payment.note!, style: ByajTypography.caption),
              ],
            ),
          ),
          if (!isSettled)
            IconButton(
              tooltip: l10n.deletePayment,
              icon: const Icon(Icons.delete_outline, size: 20),
              onPressed: () async {
                final ok = await showByajDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: Text(l10n.deletePayment),
                    content: Text(l10n.deletePaymentBody),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext, false),
                        child: Text(l10n.cancel),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(dialogContext, true),
                        child: Text(l10n.delete),
                      ),
                    ],
                  ),
                );
                if (ok == true) {
                  await repository.deletePayment(
                    paymentId: payment.id,
                    today: today,
                  );
                }
              },
            ),
        ],
      ),
    );
  }
}

class _SettleDialog extends StatefulWidget {
  const _SettleDialog({
    required this.initialDate,
    required this.suggestedAmount,
    required this.locale,
  });

  final DateTime initialDate;
  final int suggestedAmount;
  final String locale;

  @override
  State<_SettleDialog> createState() => _SettleDialogState();
}

class _SettleDialogState extends State<_SettleDialog> {
  late DateTime _date = widget.initialDate;
  // Suggested settlement amount, pre-grouped so the dialog opens showing
  // `5,82,800` rather than waiting for a keystroke to reformat it.
  late final TextEditingController _controller = TextEditingController(
    text: formatRupeeInput(paiseToInputString(widget.suggestedAmount)),
  );
  bool _includePayment = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.settleTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.settleBody, style: ByajTypography.caption),
          const SizedBox(height: 12),
          InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _date,
                firstDate: DateTime.utc(1970),
                lastDate: DateTime.utc(2100),
              );
              if (picked != null) {
                setState(() => _date = DateTime.utc(
                    picked.year, picked.month, picked.day));
              }
            },
            child: InputDecorator(
              decoration: InputDecoration(labelText: l10n.settledDate),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(formatDate(_date, locale: widget.locale)),
                  const Icon(Icons.calendar_today, size: 16),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _includePayment,
            title: Text(l10n.finalPayment),
            onChanged: (value) => setState(() => _includePayment = value),
          ),
          if (_includePayment)
            TextField(
              controller: _controller,
              decoration: const InputDecoration(prefixText: '\u20B9 '),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              // Same 3-2-2 formatter as every other rupee field in the app.
              inputFormatters: const [IndianCurrencyFormatter()],
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            final amount = _includePayment
                ? _positiveOrNull(parseGroupedRupees(_controller.text))
                : null;
            Navigator.pop(context, (date: _date, amount: amount));
          },
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

int? _positiveOrNull(int? value) =>
    (value == null || value <= 0) ? null : value;
