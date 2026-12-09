import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/mappers.dart';
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/person_ledger_calculator.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/domain/validation.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/format.dart';
import '../../ui/money_input.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// Add or edit a payment, with a live split preview and an overpayment guard.
///
/// Selection is two-step on purpose: pick a **Person** first (always shown by
/// name), then pick which of that person's loans to pay. Listing loans under a
/// "Person" label is what used to show `LEND - 30/11/2024 - ₹50,000` where a
/// person's name belonged.
class PaymentFormPage extends ConsumerStatefulWidget {
  const PaymentFormPage({super.key, this.loanId, this.personId, this.paymentId});

  final int? loanId;
  final int? personId;
  final int? paymentId;

  @override
  ConsumerState<PaymentFormPage> createState() => _PaymentFormPageState();
}

class _PaymentFormPageState extends ConsumerState<PaymentFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  int? _personId;
  int? _loanId;
  DateTime _date = dateOnlyFrom(DateTime.now());
  AllocationRule _rule = AllocationRule.interestFirst;
  bool _saving = false;
  bool _hydrated = false;

  @override
  void initState() {
    super.initState();
    _loanId = widget.loanId;
    _personId = widget.personId;
    WidgetsBinding.instance.addPostFrameCallback((_) => _hydrate());
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _hydrate() async {
    if (_hydrated) {
      return;
    }
    final repository = ref.read(repositoryProvider);
    if (widget.paymentId != null) {
      final payment = await repository.paymentById(widget.paymentId!);
      if (payment != null && mounted) {
        _loanId = payment.loanId;
        _personId = payment.personId;
        _date = dateOnlyFrom(parseDateKey(payment.date));
        _rule = AllocationRule.fromWire(payment.allocationRule);
        _amountController.text =
            formatRupeeInput(paiseToInputString(payment.amountPaise));
        _noteController.text = payment.note ?? '';
      }
    }
    // Resolve the owning person from whichever loan we ended up bound to.
    if (_loanId != null) {
      final loan = await repository.loanById(_loanId!);
      if (loan != null && mounted) {
        _personId = loan.personId;
      }
    }
    if (mounted) {
      setState(() => _hydrated = true);
    }
  }

  PersonPaymentApplication? _preview(List<LoanSpec> loans, List<PaymentSpec> existing) {
    final amount = parseGroupedRupees(_amountController.text);
    if (amount == null || amount <= 0 || loans.isEmpty ||
        _date.isBefore(loans.first.startDate)) {
      return null;
    }
    final previous = existing.where((p) => p.id == widget.paymentId).firstOrNull;
    final candidate = PaymentSpec(id: widget.paymentId ?? -1, loanId: 0, date: _date,
      amountPaise: amount, allocationRule: _rule,
      createdAtMs: previous?.createdAtMs ?? DateTime.now().toUtc().millisecondsSinceEpoch);
    final result = const PersonLedgerCalculator().compute(activeLoans: loans,
      payments: [...existing.where((p) => p.id != candidate.id), candidate], asOfDate: _date);
    return result.payments.where((p) => p.paymentId == candidate.id).firstOrNull;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false) || _personId == null) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _saving = true);
    final repository = ref.read(repositoryProvider);
    final today = ref.read(todayProvider);
    final amount = parseGroupedRupees(_amountController.text)!;
    final loans = ref.read(loansByPersonProvider)[_personId!] ?? const <LoanRow>[];
    final allowed = loans.where((l) => widget.paymentId != null || l.status == LoanStatus.active.wireName).toList()
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    if (allowed.isEmpty || _date.isBefore(parseDateKey(allowed.first.startDate))) {
      setState(() => _saving = false);
      messenger.showSnackBar(SnackBar(content: Text(allowed.isEmpty ? l10n.noActivePersonLoans :
        '${l10n.errorPaymentBeforeLoanStart} ${formatDate(parseDateKey(allowed.first.startDate), locale: Localizations.localeOf(context).languageCode)}')));
      return;
    }
    try {
      if (widget.paymentId == null) {
        await repository.addPersonPayment(
          personId: _personId!,
          date: _date,
          amountPaise: amount,
          rule: _rule,
          note: _noteController.text,
          today: today,
        );
      } else {
        await repository.editPayment(
          paymentId: widget.paymentId!,
          date: _date,
          amountPaise: amount,
          rule: _rule,
          note: _noteController.text,
          today: today,
        );
      }
      navigator.pop(true);
    } on DomainException catch (error) {
      if (mounted) {
        setState(() => _saving = false);
        messenger.showSnackBar(SnackBar(
          content: Text(switch (error.code) {
            DomainErrorCode.amountNotPositive => l10n.errorAmountNotPositive,
            DomainErrorCode.paymentBeforeLoanStart =>
              l10n.errorPaymentBeforeLoanStart,
            DomainErrorCode.loanIsSettled => l10n.errorLoanIsSettled,
            _ => l10n.errorUnknown,
          }),
        ));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
      }
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime.utc(1900),
      lastDate: DateTime.utc(2200),
    );
    if (picked != null && mounted) {
      setState(() => _date = dateOnlyFrom(picked));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final loans = ref.watch(loansStreamProvider).valueOrNull ?? const [];
    final persons = ref.watch(personsStreamProvider).valueOrNull ?? const [];
    final personLoans = loans.where((row) => row.personId == _personId).toList()
      ..sort((a, b) { final c = a.startDate.compareTo(b.startDate); return c != 0 ? c : a.id.compareTo(b.id); });
    final ids = personLoans.map((l) => l.id).toSet();
    final existing = (ref.watch(paymentsStreamProvider).valueOrNull ?? const <PaymentRow>[])
        .where((p) => p.personId == _personId && (p.loanId == null || ids.contains(p.loanId)))
        .map(paymentRowToSpec).toList();
    final specs = personLoans.map(loanRowToSpec).toList();
    final preview = !_hydrated ? null : _preview(specs, existing);
    final summary = _personId == null ? null : ref.watch(personSummaryProvider(_personId!));
    final allowed = personLoans.where((l) => widget.paymentId != null || l.status == LoanStatus.active.wireName).toList();
    final dateError = allowed.isNotEmpty && _date.isBefore(parseDateKey(allowed.first.startDate));
    final due = specs.isEmpty ? null : const PersonLedgerCalculator().compute(
      activeLoans: specs, payments: existing.where((p) => p.id != widget.paymentId), asOfDate: _date);
    final eligibleIds = specs.where((l) => !l.startDate.isAfter(_date) &&
      (!l.isSettled || !dateOnlyFrom(l.settledDate!).isBefore(_date))).map((l) => l.id).toSet();
    final eligibleBalances = due?.loans.where((l) => eligibleIds.contains(l.loanId)) ?? const <PersonLoanBalance>[];
    final exactDue = eligibleBalances.fold(BigInt.zero, (sum, loan) => sum + switch (_rule) {
      AllocationRule.interestFirst => loan.totalPayablePaise,
      AllocationRule.interestOnly => loan.totalInterestPaise,
      AllocationRule.principalOnly => loan.currentPrincipalPaise,
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.paymentId == null ? l10n.addPayment : l10n.editPayment,
        ),
      ),
      body: !_hydrated
          ? const LoadingState()
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (widget.personId != null || widget.loanId != null || widget.paymentId != null)
                    Text(persons.where((p) => p.id == _personId).map((p) => p.name).firstOrNull ?? '',
                        style: ByajTypography.title)
                  else
                    DropdownButtonFormField<int>(
                      initialValue: _personId,
                      isExpanded: true,
                      decoration: InputDecoration(labelText: l10n.person),
                      items: [for (final person in persons)
                        DropdownMenuItem(value: person.id, child: Text(person.name, overflow: TextOverflow.ellipsis))],
                      validator: (value) => value == null ? l10n.selectPersonFirst : null,
                      onChanged: (value) => setState(() => _personId = value),
                    ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _amountController,
                    decoration: InputDecoration(
                      labelText: l10n.paymentAmount,
                      prefixText: '\u20B9 ',
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    // Same 3-2-2 formatter as every other rupee field, and the
                    // live split preview below reads it through the same
                    // comma-stripping parser, so the preview cannot disagree
                    // with what the field shows.
                    inputFormatters: const [IndianCurrencyFormatter()],
                    validator: (value) {
                      final paise = parseGroupedRupees(value ?? '');
                      return paise == null || paise <= 0
                          ? l10n.errorAmountNotPositive
                          : null;
                    },
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: InputDecoration(labelText: l10n.paymentDate),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(formatDate(_date, locale: locale)),
                          const Icon(Icons.calendar_today, size: 16),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<AllocationRule>(
                    initialValue: _rule,
                    decoration: InputDecoration(labelText: l10n.allocation),
                    items: [
                      DropdownMenuItem(
                          value: AllocationRule.interestFirst,
                          child: Text(l10n.interestFirst)),
                      DropdownMenuItem(
                          value: AllocationRule.principalOnly,
                          child: Text(l10n.principalOnly)),
                      DropdownMenuItem(
                          value: AllocationRule.interestOnly,
                          child: Text(l10n.interestOnly)),
                    ],
                    onChanged: (value) => setState(() {
                      if (value != null) {
                        _rule = value;
                      }
                    }),
                  ),
                  if (dateError)
                    Text('${l10n.errorPaymentBeforeLoanStart} ${formatDate(parseDateKey(allowed.first.startDate), locale: locale)}',
                      style: TextStyle(color: palette.warning)),
                  if (summary != null) ...[
                    const SizedBox(height: 12),
                    LabeledValue(label: l10n.currentPrincipal, value: formatMoney(summary.lend.principalPaise, locale: locale)),
                    LabeledValue(label: l10n.totalInterest, value: formatMoney(summary.lend.interestPaise, locale: locale)),
                    LabeledValue(label: l10n.totalPayable, value: formatMoney(summary.lend.finalPaise, locale: locale), emphasize: true),
                  ],
                  if (preview != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: preview.overpaymentPaise > BigInt.zero
                            ? palette.warningSurface
                            : palette.neutralSurface,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.paymentPreview(
                              formatMoneyBare(paiseToInt(preview.interestPaidPaise),
                                  locale: locale),
                              formatMoneyBare(paiseToInt(preview.principalPaidPaise),
                                  locale: locale),
                              formatMoneyBare(paiseToInt(preview.pendingInterestAfterPaise),
                                  locale: locale),
                            ),
                            style: ByajTypography.amountSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${l10n.currentPrincipal}: '
                            '${formatMoney(paiseToInt(preview.principalAfterPaise), locale: locale)}',
                            style: ByajTypography.caption,
                          ),
                          if (preview.overpaymentPaise > BigInt.zero) ...[
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.warning_amber,
                                    size: 16, color: palette.warning),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    l10n.overpaymentWarning(formatMoneyBare(
                                        paiseToInt(preview.overpaymentPaise),
                                        locale: locale)),
                                    style: ByajTypography.caption
                                        .copyWith(color: palette.warning),
                                  ),
                                ),
                              ],
                            ),
                            if (specs.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              TextButton.icon(
                                onPressed: () {
                                  _amountController.text = formatRupeeInput(
                                    paiseToInputString(
                                      paiseToInt(exactDue),
                                    ),
                                  );
                                  setState(() {});
                                },
                                icon: const Icon(Icons.auto_fix_high, size: 16),
                                label: Text(l10n.useExactDueAmount),
                              ),
                            ],
                          ],
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _noteController,
                    decoration: InputDecoration(labelText: l10n.notes),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 20),
                  PrimaryButton(
                    label: _saving ? '...' : l10n.save,
                    icon: Icons.check,
                    onPressed: _saving ? null : _save,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }
}

/// Loan label used only in the second selector, after a person is chosen.
String loanOptionLabel(LoanRow row, String locale) {
  return '${formatDate(parseDateKey(row.startDate), locale: locale)} - '
      '${formatMoney(row.originalPrincipalPaise, locale: locale, decimals: false)}';
}
