import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/domain/validation.dart';
import 'package:byaj_book/data/mappers.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// Add or edit a loan. A new person can be created inline.
class LoanFormPage extends ConsumerStatefulWidget {
  const LoanFormPage({super.key, this.loanId, this.personId});

  final int? loanId;
  final int? personId;

  @override
  ConsumerState<LoanFormPage> createState() => _LoanFormPageState();
}

class _LoanFormPageState extends ConsumerState<LoanFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _rateController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();

  bool _loaded = false;
  bool _creatingNewPerson = true;
  int? _selectedPersonId;
  LoanDirection _direction = LoanDirection.lend;
  DateTime _startDate = dateOnlyFrom(DateTime.now());
  RateMode _rateMode = RateMode.monthlyRupees;
  InterestType _interestType = InterestType.simple;
  CompoundingFrequency _compoundingFreq = CompoundingFrequency.yearly;
  bool _compoundExemption = false;
  RoundingMode _rounding = RoundingMode.none;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _hydrate());
  }

  @override
  void dispose() {
    _amountController.dispose();
    _rateController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _applyDefaults(AppSettings settings) {
    _rateMode = settings.defaultRateMode;
    _interestType = settings.defaultInterestType;
    _compoundingFreq = settings.defaultCompoundingFreq;
    _compoundExemption = settings.defaultCompoundExemption;
    _rounding = settings.defaultRounding;
  }

  Future<void> _hydrate() async {
    if (_loaded) {
      return;
    }
    final settings = ref.read(settingsControllerProvider);
    final repository = ref.read(repositoryProvider);
    final today = ref.read(todayProvider);
    _startDate = today;

    if (widget.loanId != null) {
      final loan = await repository.loanById(widget.loanId!);
      if (loan != null && mounted) {
        final spec = loanRowToSpec(loan);
        _amountController.text =
            paiseToInputString(loan.originalPrincipalPaise);
        _rateController.text = rateToInputString(spec.interest.rateScaled);
        _direction = spec.direction;
        _startDate = spec.startDate;
        _rateMode = spec.interest.rateMode;
        _interestType = spec.interest.interestType;
        _compoundingFreq = spec.interest.compoundingFreq;
        _compoundExemption = spec.interest.compoundExemption;
        _rounding = spec.rounding;
        _notesController.text = loan.notes ?? '';
        _creatingNewPerson = false;
        _selectedPersonId = loan.personId;
      }
    } else {
      _applyDefaults(settings);
      _rateController.text = _rateMode == RateMode.monthlyRupees ? '2' : '12';
      if (widget.personId != null) {
        _creatingNewPerson = false;
        _selectedPersonId = widget.personId;
      }
    }
    if (mounted) {
      setState(() => _loaded = true);
    }
  }

  String? _validateAmount(String? value) {
    final paise = parseRupeesToPaise(value ?? '');
    if (paise == null || paise <= 0) {
      return AppLocalizations.of(context).errorAmountNotPositive;
    }
    return null;
  }

  String? _validateRate(String? value) {
    final scaled = parseRateToScaled(value ?? '');
    if (scaled == null || scaled < 0) {
      return AppLocalizations.of(context).errorRateNegative;
    }
    return null;
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime.utc(1970),
      lastDate: DateTime.utc(2100),
    );
    if (picked != null) {
      setState(() => _startDate = dateOnlyFrom(picked));
    }
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    setState(() => _saving = true);

    final repository = ref.read(repositoryProvider);
    final today = ref.read(todayProvider);
    final interest = InterestSpec(
      rateScaled: parseRateToScaled(_rateController.text)!,
      rateMode: _rateMode,
      interestType: _interestType,
      compoundingFreq: _compoundingFreq,
      compoundExemption: _compoundExemption,
    );
    final amountPaise = parseRupeesToPaise(_amountController.text)!;

    try {
      int personId;
      if (_creatingNewPerson) {
        final person = await repository.createPerson(
          name: _nameController.text,
          phone: _phoneController.text,
        );
        personId = person.id;
      } else {
        personId = _selectedPersonId!;
      }

      if (widget.loanId == null) {
        await repository.createLoan(
          personId: personId,
          direction: _direction,
          originalPrincipalPaise: amountPaise,
          startDate: _startDate,
          interest: interest,
          rounding: _rounding,
          notes: _notesController.text,
          today: today,
        );
      } else {
        await repository.editLoan(
          loanId: widget.loanId!,
          direction: _direction,
          originalPrincipalPaise: amountPaise,
          startDate: _startDate,
          interest: interest,
          rounding: _rounding,
          notes: _notesController.text,
          today: today,
        );
      }
      navigator.pop();
    } on DomainException catch (error) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_messageFor(error.code, l10n))),
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
      }
    }
  }

  static String _messageFor(DomainErrorCode code, AppLocalizations l10n) {
    return switch (code) {
      DomainErrorCode.amountNotPositive => l10n.errorAmountNotPositive,
      DomainErrorCode.paymentBeforeLoanStart =>
        l10n.errorPaymentBeforeLoanStart,
      DomainErrorCode.loanIsSettled => l10n.errorLoanIsSettled,
      DomainErrorCode.startDateAfterExistingPayment =>
        l10n.errorStartDateAfterExistingPayment,
      DomainErrorCode.settledDateBeforeStartDate =>
        l10n.errorSettledDateBeforeStart,
      DomainErrorCode.personNameEmpty => l10n.errorPersonNameEmpty,
      DomainErrorCode.negativeRate => l10n.errorRateNegative,
      DomainErrorCode.endDateBeforeStartDate => l10n.errorUnknown,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final persons = ref.watch(personsStreamProvider).valueOrNull ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.loanId == null ? l10n.addLoan : l10n.editLoan),
      ),
      body: !_loaded
          ? const LoadingState()
          : Builder(builder: (context) {
          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (widget.loanId == null) ...[
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(
                        value: true,
                        label: Text(l10n.newPerson),
                        icon: const Icon(Icons.person_add_alt),
                      ),
                      ButtonSegment(
                        value: false,
                        label: Text(l10n.existingPerson),
                        icon: const Icon(Icons.people_outline),
                      ),
                    ],
                    selected: {_creatingNewPerson},
                    onSelectionChanged: (selection) => setState(
                      () => _creatingNewPerson = selection.first,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                if (_creatingNewPerson && widget.loanId == null) ...[
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(labelText: l10n.personName),
                    validator: (value) =>
                        LoanValidation.personNameError(value ?? '') != null
                            ? l10n.errorPersonNameEmpty
                            : null,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _phoneController,
                    decoration: InputDecoration(labelText: l10n.phone),
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                  ),
                ] else ...[
                  DropdownButtonFormField<int>(
                    initialValue: _selectedPersonId,
                    decoration: InputDecoration(labelText: l10n.person),
                    items: [
                      for (final person in persons)
                        DropdownMenuItem(
                          value: person.id,
                          child: Text(
                            person.name,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    validator: (value) =>
                        value == null ? l10n.errorPersonNameEmpty : null,
                    onChanged: (value) =>
                        setState(() => _selectedPersonId = value),
                  ),
                ],
                const SizedBox(height: 12),
                SegmentedButton<LoanDirection>(
                  segments: [
                    ButtonSegment(
                      value: LoanDirection.lend,
                      label: Text(l10n.lend),
                      icon: const Icon(Icons.arrow_upward),
                    ),
                    ButtonSegment(
                      value: LoanDirection.borrow,
                      label: Text(l10n.borrow),
                      icon: const Icon(Icons.arrow_downward),
                    ),
                  ],
                  selected: {_direction},
                  onSelectionChanged: (selection) =>
                      setState(() => _direction = selection.first),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _amountController,
                  decoration: InputDecoration(
                    labelText: l10n.loanAmount,
                    prefixText: '\u20B9 ',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  validator: _validateAmount,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _rateController,
                        decoration: InputDecoration(labelText: l10n.rate),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                        ],
                        validator: _validateRate,
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<RateMode>(
                        initialValue: _rateMode,
                        decoration: InputDecoration(labelText: l10n.rateMode),
                        items: [
                          DropdownMenuItem(
                            value: RateMode.monthlyRupees,
                            child: Text(l10n.monthlyRupees),
                          ),
                          DropdownMenuItem(
                            value: RateMode.annualPercent,
                            child: Text(l10n.annualPercent),
                          ),
                        ],
                        onChanged: (value) => setState(() {
                          if (value != null) {
                            _rateMode = value;
                          }
                        }),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SegmentedButton<InterestType>(
                  segments: [
                    ButtonSegment(
                        value: InterestType.simple, label: Text(l10n.simple)),
                    ButtonSegment(
                        value: InterestType.compound,
                        label: Text(l10n.compound)),
                  ],
                  selected: {_interestType},
                  onSelectionChanged: (selection) =>
                      setState(() => _interestType = selection.first),
                ),
                if (_interestType == InterestType.compound) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<CompoundingFrequency>(
                    initialValue: _compoundingFreq,
                    decoration:
                        InputDecoration(labelText: l10n.compoundingFreq),
                    items: [
                      DropdownMenuItem(
                          value: CompoundingFrequency.yearly,
                          child: Text(l10n.yearly)),
                      DropdownMenuItem(
                          value: CompoundingFrequency.halfYearly,
                          child: Text(l10n.halfYearly)),
                      DropdownMenuItem(
                          value: CompoundingFrequency.quarterly,
                          child: Text(l10n.quarterly)),
                      DropdownMenuItem(
                          value: CompoundingFrequency.monthly,
                          child: Text(l10n.monthly)),
                    ],
                    onChanged: (value) => setState(() {
                      if (value != null) {
                        _compoundingFreq = value;
                      }
                    }),
                  ),
                  const SizedBox(height: 6),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _compoundExemption,
                    title: Text(l10n.compoundExemption),
                    subtitle: Text(l10n.compoundExemptionHint,
                        style: ByajTypography.caption),
                    onChanged: (value) =>
                        setState(() => _compoundExemption = value),
                  ),
                ],
                const SizedBox(height: 6),
                DropdownButtonFormField<RoundingMode>(
                  initialValue: _rounding,
                  decoration: InputDecoration(labelText: l10n.rounding),
                  items: [
                    DropdownMenuItem(
                        value: RoundingMode.none, child: Text(l10n.roundingNone)),
                    DropdownMenuItem(
                        value: RoundingMode.rupee1,
                        child: Text(l10n.roundingRupee1)),
                    DropdownMenuItem(
                        value: RoundingMode.rupee10,
                        child: Text(l10n.roundingRupee10)),
                  ],
                  onChanged: (value) => setState(() {
                    if (value != null) {
                      _rounding = value;
                    }
                  }),
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: _pickStartDate,
                  child: InputDecorator(
                    decoration: InputDecoration(labelText: l10n.startDate),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(formatDateKey(_startDate)),
                        const Icon(Icons.calendar_today, size: 16),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _notesController,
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
          );
        }),
    );
  }
}
