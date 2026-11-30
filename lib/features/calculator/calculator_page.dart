import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/domain/rational.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/format.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../ledger/loan_form_page.dart';

/// Interest calculator that uses exactly the same engine as the ledger, so a
/// figure shown here is the figure the book will keep.
class CalculatorPage extends ConsumerStatefulWidget {
  const CalculatorPage({super.key});

  @override
  ConsumerState<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends ConsumerState<CalculatorPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabCalculator),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: l10n.interestType),
            Tab(text: l10n.emiTab),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [_InterestTab(), _EmiTab()],
      ),
    );
  }
}

class _InterestTab extends ConsumerStatefulWidget {
  const _InterestTab();

  @override
  ConsumerState<_InterestTab> createState() => _InterestTabState();
}

class _InterestTabState extends ConsumerState<_InterestTab> {
  final _principalController = TextEditingController(text: '100000');
  final _rateController = TextEditingController(text: '2');
  final _monthsController = TextEditingController(text: '12');

  RateMode _rateMode = RateMode.monthlyRupees;
  InterestType _interestType = InterestType.simple;
  CompoundingFrequency _frequency = CompoundingFrequency.yearly;
  bool _exemption = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final settings = ref.read(settingsControllerProvider);
      if (!mounted) {
        return;
      }
      setState(() {
        _rateMode = settings.defaultRateMode;
        _interestType = settings.defaultInterestType;
        _frequency = settings.defaultCompoundingFreq;
        _exemption = settings.defaultCompoundExemption;
      });
    });
  }

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _monthsController.dispose();
    super.dispose();
  }

  int? get _principalPaise => parseRupeesToPaise(_principalController.text);

  int? get _rateScaled => parseRateToScaled(_rateController.text);

  int? get _months => int.tryParse(_monthsController.text.trim());

  /// Interest over N whole months, computed with the real engine.
  BigInt? _interestPaise() {
    final principal = _principalPaise;
    final rate = _rateScaled;
    final months = _months;
    if (principal == null || principal <= 0) {
      return null;
    }
    if (rate == null || rate < 0) {
      return null;
    }
    if (months == null || months <= 0) {
      return null;
    }
    final spec = InterestSpec(
      rateScaled: rate,
      rateMode: _rateMode,
      interestType: _interestType,
      compoundingFreq: _frequency,
      compoundExemption: _exemption,
    );
    final start = DateTime.utc(2000, 1, 1);
    final period = PeriodBetween(
      startDate: start,
      endDate: addMonthsClamped(start, months),
      totalMonths: months,
      leftoverDays: 0,
      monthsFactor: Rational.fromInt(months),
    );
    return spec.periodInterestPaise(BigInt.from(principal), period);
  }

  void _saveToBook() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const LoanFormPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final interest = _interestPaise();
    final principal = _principalPaise ?? 0;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextFormField(
          controller: _principalController,
          decoration: InputDecoration(
            labelText: l10n.principal,
            prefixText: '\u20B9 ',
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
          ],
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _rateController,
                decoration: InputDecoration(labelText: l10n.rate),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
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
                      child: Text(l10n.monthlyRupees)),
                  DropdownMenuItem(
                      value: RateMode.annualPercent,
                      child: Text(l10n.annualPercent)),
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
        TextFormField(
          controller: _monthsController,
          decoration: InputDecoration(labelText: l10n.durationMonths),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        SegmentedButton<InterestType>(
          segments: [
            ButtonSegment(
                value: InterestType.simple, label: Text(l10n.simple)),
            ButtonSegment(
                value: InterestType.compound, label: Text(l10n.compound)),
          ],
          selected: {_interestType},
          onSelectionChanged: (selection) =>
              setState(() => _interestType = selection.first),
        ),
        if (_interestType == InterestType.compound) ...[
          const SizedBox(height: 12),
          DropdownButtonFormField<CompoundingFrequency>(
            initialValue: _frequency,
            decoration: InputDecoration(labelText: l10n.compoundingFreq),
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
                _frequency = value;
              }
            }),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _exemption,
            title: Text(l10n.compoundExemption),
            onChanged: (value) => setState(() => _exemption = value),
          ),
        ],
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ByajColors.lend.withValues(alpha: 0.3)),
          ),
          child: Column(
            children: [
              LabeledValue(
                label: l10n.totalInterest,
                value: interest == null
                    ? '-'
                    : formatMoney(interest.toInt(), locale: locale),
                emphasize: true,
                valueColor: ByajColors.lend,
              ),
              LabeledValue(
                label: l10n.totalAmount,
                value: interest == null
                    ? '-'
                    : formatMoney(principal + interest.toInt(), locale: locale),
                emphasize: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: l10n.saveToBook,
          icon: Icons.menu_book,
          onPressed: _saveToBook,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _EmiTab extends StatefulWidget {
  const _EmiTab();

  @override
  State<_EmiTab> createState() => _EmiTabState();
}

class _EmiTabState extends State<_EmiTab> {
  final _principalController = TextEditingController(text: '500000');
  final _rateController = TextEditingController(text: '12');
  final _monthsController = TextEditingController(text: '24');

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _monthsController.dispose();
    super.dispose();
  }

  /// EMI = P * r * (1+r)^n / ((1+r)^n - 1), kept exact in [Rational] and
  /// rounded to the paise only at the end - no `double` anywhere.
  BigInt? _emiPaise() {
    final principal = parseRupeesToPaise(_principalController.text);
    final rateScaled = parseRateToScaled(_rateController.text);
    final months = int.tryParse(_monthsController.text.trim());
    if (principal == null || principal <= 0) {
      return null;
    }
    if (rateScaled == null || rateScaled < 0) {
      return null;
    }
    if (months == null || months <= 0) {
      return null;
    }
    // Annual percent is divided by 12 exactly; a monthly rate is used directly.
    final rate = Rational(
      BigInt.from(rateScaled),
      BigInt.from(12000000),
    );
    if (rate.isZero) {
      return Rational.fromInt(principal ~/ months).toBigIntHalfUp();
    }
    final growth = (Rational.one + rate).pow(months);
    final denominator = growth - Rational.one;
    if (denominator.isZero) {
      return null;
    }
    final emi =
        Rational.fromInt(principal) * rate * growth / denominator;
    return emi.toBigIntHalfUp();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final emi = _emiPaise();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextFormField(
          controller: _principalController,
          decoration: InputDecoration(
            labelText: l10n.principal,
            prefixText: '\u20B9 ',
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _rateController,
          decoration: InputDecoration(
            labelText: '${l10n.rate} (${l10n.annualPercent})',
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _monthsController,
          decoration: InputDecoration(labelText: l10n.durationMonths),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ByajColors.neutral.withValues(alpha: 0.3)),
          ),
          child: LabeledValue(
            label: l10n.emiAmount,
            value: emi == null ? '-' : formatMoney(emi.toInt(), locale: locale),
            emphasize: true,
          ),
        ),
        const SizedBox(height: 10),
        Text(l10n.emiNote, style: ByajTypography.caption),
        const SizedBox(height: 24),
      ],
    );
  }
}
