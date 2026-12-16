import 'package:byaj_book/ui/motion.dart';
import 'dart:convert';
import 'dart:math' as math;

import 'package:byaj_book/data/mappers.dart';
import 'package:byaj_book/domain/emi_engine.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/domain/rational.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/services/file_share.dart';
import 'package:byaj_book/state/lock_controller.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:byaj_book/ui/export_choice.dart';
import 'package:byaj_book/ui/format.dart';
import 'package:byaj_book/ui/money_input.dart';
import 'package:byaj_book/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:share_plus/share_plus.dart';

const _emiStorageKey = 'byaj.emi.inputs.v1';
Rational _rat(int n, [int d = 1]) => Rational(BigInt.from(n), BigInt.from(d));
String _percent(Rational r, [int decimals = 3]) => r.toDouble().toStringAsFixed(decimals).replaceFirst(RegExp(r'\.?0+$'), '');
String _plain(BigInt p) {
  final sign = p.isNegative ? '-' : '';
  final magnitude = p.abs();
  return '$sign${magnitude ~/ BigInt.from(100)}.${(magnitude % BigInt.from(100)).toString().padLeft(2, '0')}';
}
String _amount(BigInt p, String locale) {
  final sign = p.isNegative ? '-' : '';
  final magnitude = p.abs();
  return '$sign₹${groupIndianDigits('${magnitude ~/ BigInt.from(100)}')}.${(magnitude % BigInt.from(100)).toString().padLeft(2, '0')}';
}

/// A read-only planning view. Person mode never writes any ledger table.
class EmiPage extends ConsumerStatefulWidget {
  const EmiPage({super.key, this.personId});
  final int? personId;
  @override
  ConsumerState<EmiPage> createState() => _EmiPageState();
}

class _EmiPageState extends ConsumerState<EmiPage> {
  final _loan = TextEditingController();
  final _extra = TextEditingController();
  final _rate = TextEditingController();
  final _tenure = TextEditingController();
  Rational _monthlyRate = _rat(1);
  int _months = 36;
  DateTime _first = DateTime(DateTime.now().year, DateTime.now().month);
  bool _annual = false, _years = false, _monthlyView = false, _allMonths = false, _busy = false;
  int? _selectedYear;
  EmiResult? _cached;
  int _resetTurns = 0;
  bool _dirty = false;
  Future<void> _writeQueue = Future.value();

  @override
  void initState() {
    super.initState();
    _defaults();
    if (widget.personId == null) _load();
  }

  void _defaults() {
    var principal = 50000000;
    var interest = 0;
    var rate = _rat(1);
    var months = 36;
    final now = DateTime.now();
    var first = DateTime(now.year, now.month);
    if (widget.personId != null) {
      final summary = ref.read(personSummaryProvider(widget.personId!));
      principal = summary?.lend.principalPaise ?? 0;
      interest = summary?.lend.interestPaise ?? 0;
      final loans = ref.read(loansByPersonProvider)[widget.personId!] ?? [];
      final snapshots = ref.read(loanSnapshotsProvider).snapshots;
      rate = weightedMonthlyRate([
        for (final loan in loans)
          if (loan.status == LoanStatus.active.wireName && snapshots[loan.id] != null)
            WeightedEmiRate(principalPaise: BigInt.from(snapshots[loan.id]!.principalPaise),
              monthlyRatePct: loanRowToSpec(loan).interest.monthlyRate * _rat(100)),
      ]);
      months = 12;
      first = DateTime(now.year, now.month + 1);
    }
    _loan.text = formatRupeeInput(paiseToInputString(principal));
    _extra.text = formatRupeeInput(paiseToInputString(interest));
    _monthlyRate = rate;
    _rate.text = _percent(rate);
    _months = months;
    _tenure.text = '$months';
    _first = first;
    _annual = false;
    _years = false;
    _cached = null;
  }

  Future<void> _load() async {
    try {
      final raw = await ref.read(secureStorageProvider).readValue(_emiStorageKey);
      if (raw == null || !mounted || _dirty) return;
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final loan = data['loan'] as int;
      final extra = data['extra'] as int;
      final n = data['months'] as int;
      final numerator = BigInt.parse(data['rateN'] as String);
      final denominator = BigInt.parse(data['rateD'] as String);
      final year = data['year'] as int, month = data['month'] as int;
      if (loan < 0 || extra < 0 || n < 1 || n > 1200 || numerator.isNegative || denominator <= BigInt.zero || year < 1900 || year > 2200 || month < 1 || month > 12) return;
      setState(() {
        _loan.text = formatRupeeInput(paiseToInputString(loan));
        _extra.text = formatRupeeInput(paiseToInputString(extra));
        _monthlyRate = Rational(numerator, denominator);
        _rate.text = _percent(_monthlyRate);
        _months = n;
        _tenure.text = '$n';
        _first = DateTime(year, month);
        _cached = null;
      });
    } catch (_) {
      // Invalid or unavailable preferences never touch the ledger.
    }
  }

  Future<void> _persist() async {
    if (widget.personId != null) return;
    final loan = parseGroupedRupees(_loan.text), extra = parseGroupedRupees(_extra.text);
    if (loan == null || extra == null) return;
    final storage = ref.read(secureStorageProvider);
    final payload = jsonEncode({
      'loan': loan, 'extra': extra, 'months': _months,
      'rateN': _monthlyRate.numerator.toString(), 'rateD': _monthlyRate.denominator.toString(),
      'year': _first.year, 'month': _first.month,
    });
    _writeQueue = _writeQueue.then((_) async {
      try { await storage.writeValue(_emiStorageKey, payload); } catch (_) {}
    });
    await _writeQueue;
  }

  void _changed() { _dirty = true; setState(() => _cached = null); _persist(); }
  @override
  void dispose() { _loan.dispose(); _extra.dispose(); _rate.dispose(); _tenure.dispose(); super.dispose(); }

  EmiInput? get _input {
    final loan = parseGroupedRupees(_loan.text), extra = parseGroupedRupees(_extra.text);
    if (loan == null || extra == null || parseRateToScaled(_rate.text) == null || _months < 1 || _months > 1200) return null;
    return EmiInput(loanAmountPaise: loan, extraAmountPaise: extra,
      monthlyRatePct: _monthlyRate, tenureMonths: _months,
      firstEmiYear: _first.year, firstEmiMonth: _first.month);
  }

  void _rateChanged(String value) {
    final scaled = parseRateToScaled(value);
    if (scaled != null) _monthlyRate = Rational(BigInt.from(scaled), BigInt.from(_annual ? 120000 : 10000));
    _changed();
  }
  void _setRate(Rational value) {
    _monthlyRate = value;
    _rate.text = _percent(_annual ? value * _rat(12) : value);
    _changed();
  }
  Future<void> _pickMonth() async {
    var year = _first.year;
    final locale = Localizations.localeOf(context).languageCode;
    final picked = await showDialog<DateTime>(context: context, builder: (dialogContext) => StatefulBuilder(
      builder: (dialogContext, update) => AlertDialog(
        title: Row(children: [
          IconButton(onPressed: year > 1900 ? () => update(() => year--) : null, icon: const Icon(Icons.chevron_left)),
          Expanded(child: Text('$year', textAlign: TextAlign.center)),
          IconButton(onPressed: year < 2200 ? () => update(() => year++) : null, icon: const Icon(Icons.chevron_right)),
        ]),
        content: SizedBox(width: 280, child: Wrap(spacing: 4, runSpacing: 4, alignment: WrapAlignment.center,
          children: [for (var month = 1; month <= 12; month++)
            SizedBox(width: 80, child: TextButton(onPressed: () => Navigator.pop(dialogContext, DateTime(year, month)),
              child: Text(DateFormat('MMM', locale).format(DateTime(year, month)), maxLines: 1))) ])),
        actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(AppLocalizations.of(dialogContext).cancel))],
      )));
    if (picked != null) { _first = picked; _changed(); }
  }

  String _filename(String? name) {
    final now = DateTime.now();
    final stamp = DateFormat('dd-MM-yyyy').format(now);
    if (name == null) return 'byaj_emi_schedule_$stamp.csv';
    final cleaned = name.replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}\s_-]', unicode: true), '')
      .replaceAll(RegExp(r'[\s_-]+', unicode: true), '_').replaceAll(RegExp(r'^_+|_+$'), '');
    return 'byaj_emi_${cleaned.isEmpty ? 'person' : cleaned}_$stamp.csv';
  }

  Future<void> _export(EmiResult result, String? name) async {
    if (_busy) return;
    setState(() => _busy = true);
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final lock = ref.read(lockControllerProvider.notifier);
    try {
      final choice = await showExportChoice(context, title: l10n.emiSchedule);
      if (choice == null) return;
      lock.beginHandoff();
      try {
        final text = StringBuffer('\uFEFF#,Month,Opening,EMI,Principal,Interest,Balance\n');
        for (final row in result.monthlyRows) {
          final month = '${row.year}-${row.month.toString().padLeft(2, '0')}';
          text.writeln('${row.number},$month,${_plain(row.openingPaise)},${_plain(row.emiPaise)},${_plain(row.principalPaise)},${_plain(row.interestPaise)},${_plain(row.closingPaise)}');
        }
        final file = _filename(name);
        if (choice == ExportChoice.save) {
          final saved = await FileSharer.saveBytesToDeviceStorage(fileName: file,
            bytes: Uint8List.fromList(utf8.encode(text.toString())), mimeType: 'text/csv');
          if (saved) messenger.showSnackBar(SnackBar(content: Text(l10n.savedPhoneStorage)));
        } else {
          await FileSharer.shareText(content: text.toString(), fileName: file, mimeType: 'text/csv', subject: l10n.emiSchedule);
        }
      } finally { lock.endHandoff(); }
    } catch (_) { messenger.showSnackBar(SnackBar(content: Text(l10n.exportFailed))); }
    finally { if (mounted) setState(() => _busy = false); }
  }

  Future<void> _share(EmiInput input, EmiResult result, String locale, String? name) async {
    if (_busy) return;
    setState(() => _busy = true);
    final l10n = AppLocalizations.of(context);
    final lock = ref.read(lockControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    lock.beginHandoff();
    try {
      final last = result.monthlyRows.last;
      final range = '${DateFormat('MMM yyyy', locale).format(_first)} → ${DateFormat('MMM yyyy', locale).format(DateTime(last.year, last.month))}';
      final text = '${name ?? l10n.emiPlan}\n${l10n.emiYourMonthly}: ${_amount(result.combinedEmiPaise, locale)}\n${l10n.emiLoanAmount}: ${formatMoney(input.loanAmountPaise, locale: locale)}\n${l10n.emiExtraAmount}: ${formatMoney(input.extraAmountPaise, locale: locale)}\n${l10n.emiMonthlyRate}: ${_percent(input.monthlyRatePct)}%\n${l10n.emiTenure}: ${input.tenureMonths} ${l10n.emiMonths}\n${l10n.emiTotalInterest}: ${_amount(result.totalInterestPaise, locale)}\n${l10n.emiTotalPayable}: ${_amount(result.totalPayablePaise, locale)}\n$range';
      await SharePlus.instance.share(ShareParams(text: text, subject: l10n.emiPlan));
    } catch (_) { messenger.showSnackBar(SnackBar(content: Text(l10n.exportFailed))); }
    finally { lock.endHandoff(); if (mounted) setState(() => _busy = false); }
  }

  Widget _card(String title, Widget child, {Widget? trailing}) => Card(
    child: Padding(padding: const EdgeInsets.all(14), child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium)), if (trailing != null) trailing]),
        const SizedBox(height: 10), child,
      ])));

  Widget _moneyField(TextEditingController controller, String label, {String? helper}) => TextField(
    controller: controller, decoration: InputDecoration(labelText: label, prefixText: '₹ ', helperText: helper,
      helperMaxLines: 3), keyboardType: const TextInputType.numberWithOptions(decimal: true),
    inputFormatters: const [IndianCurrencyFormatter()], onChanged: (_) => _changed());

  Widget _segment(bool first, String left, String right, ValueChanged<bool> onChange) =>
    SegmentedButton<bool>(segments: [ButtonSegment(value: true, label: Text(left, maxLines: 1, overflow: TextOverflow.ellipsis)),
      ButtonSegment(value: false, label: Text(right, maxLines: 1, overflow: TextOverflow.ellipsis))],
      selected: {first}, onSelectionChanged: (v) => onChange(v.first), showSelectedIcon: false);

  String _wordHint(int paise) {
    final rupees = paise ~/ 100;
    if (rupees < 100000) return '';
    final unit = rupees >= 10000000 ? 10000000 : 100000;
    final hundredths = (rupees * 100 + unit ~/ 2) ~/ unit;
    final whole = hundredths ~/ 100, remainder = hundredths % 100;
    final number = remainder == 0 ? '$whole' : '$whole.${remainder.toString().padLeft(2, '0').replaceFirst(RegExp(r'0+$'), '')}';
    final hi = Localizations.localeOf(context).languageCode == 'hi';
    return '$number ${unit == 10000000 ? (hi ? 'करोड़' : 'Crore') : (hi ? 'लाख' : 'Lakh')} ${hi ? 'रुपये' : 'rupees'}';
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final palette = ByajPalette.of(context);
    final person = widget.personId == null ? null : ref.watch(personsByIdProvider)[widget.personId!];
    final input = _input;
    EmiResult? result;
    if (input != null) {
      try { result = _cached ??= const EmiCalculator().compute(input); } catch (_) { result = null; }
    }
    final loanValue = (parseGroupedRupees(_loan.text) ?? 0) ~/ 100;
    final sliderLoan = loanValue.clamp(10000, 10000000).toDouble();
    final rateValue = (_annual ? _monthlyRate * _rat(12) : _monthlyRate).toDouble();
    final rateMax = _annual ? 60.0 : 5.0;
    final tenureValue = _years ? (_months / 12).clamp(1, 30).toDouble() : _months.clamp(1, 360).toDouble();
    return Scaffold(
      appBar: AppBar(title: Text(person == null ? l.emiMode : '${l.emiPlan} — ${person.name}', overflow: TextOverflow.ellipsis), actions: [
        IconButton(tooltip: l.reset, icon: MicroAnimatedIcon(turns: _resetTurns.toDouble(), icon: const Icon(Icons.refresh)), onPressed: () { HapticFeedback.selectionClick(); _dirty = true; setState(() { _resetTurns--; _defaults(); }); _persist(); }),
        IconButton(tooltip: l.emiShare, icon: const Icon(Icons.share_outlined),
          onPressed: input == null || result == null || _busy ? null : () => _share(input, result!, locale, person?.name)),
      ]),
      body: ListView(padding: const EdgeInsets.fromLTRB(12, 8, 12, 32), children: [
        if (person != null) Card(color: palette.neutralSurface, child: Padding(padding: const EdgeInsets.all(12),
          child: Text('${person.name}: ${l.emiPrefillHint} ${l.emiPlanning}'))),
        _card(l.emiMode, Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _moneyField(_extra, l.emiExtraAmount, helper: l.emiExtraHelper),
          const SizedBox(height: 16), _moneyField(_loan, l.emiLoanAmount, helper: _wordHint(parseGroupedRupees(_loan.text) ?? 0)),
          Slider(value: sliderLoan, min: 10000, max: 10000000, divisions: 999,
            onChanged: (v) { _loan.text = formatRupeeInput('${v.round()}'); _changed(); }),
          Wrap(alignment: WrapAlignment.spaceBetween, children: const [Text('₹10K'), Text('₹1Cr')]),
          const SizedBox(height: 12), _segment(!_annual, l.emiMonthly, l.emiAnnual, (monthly) {
            setState(() { _annual = !monthly; _rate.text = _percent(_annual ? _monthlyRate * _rat(12) : _monthlyRate); }); _persist();
          }),
          const SizedBox(height: 10), TextField(controller: _rate,
            decoration: InputDecoration(labelText: l.emiRate, suffixText: _annual ? '% ${l.emiPerYear}' : '% ${l.emiPerMonth}'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')), LengthLimitingTextInputFormatter(9)],
            onChanged: _rateChanged),
          Slider(value: rateValue.clamp(0.0, rateMax), min: 0, max: rateMax, divisions: _annual ? 600 : 100,
            onChanged: (value) { final scaled = (value * 100).round(); _setRate(Rational(BigInt.from(scaled), BigInt.from(_annual ? 1200 : 100))); }),
          if (!_annual) Wrap(spacing: 6, runSpacing: 2, children: [for (final value in [75,100,125,150,200,250,300])
            MotionPressable(child: ActionChip(label: Text('${_percent(_rat(value, 100))}%'), onPressed: () => _setRate(_rat(value, 100))))]),
          if (result != null) Wrap(spacing: 14, runSpacing: 4, children: [
            Text('${l.emiMonthlyRate}: ${_percent(_monthlyRate)}%'),
            Text('${l.emiAnnualNominal}: ${_percent(result.annualNominalPct, 2)}%'),
            Text('${l.emiEffectiveAnnual}: ${_percent(result.effectiveAnnualPct, 2)}%'),
          ]),
          const SizedBox(height: 16), _segment(!_years, l.emiMonths, l.emiYears, (months) {
            setState(() { _years = !months; _tenure.text = _years ? '${(_months / 12).ceil()}' : '$_months'; });
          }),
          const SizedBox(height: 10), TextField(controller: _tenure, decoration: InputDecoration(labelText: l.emiTenure),
            keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
            onChanged: (value) { final count = int.tryParse(value); if (count != null) { final safe = math.max(1, count); _months = _years ? safe * 12 : safe; if (count == 0) _tenure.text = '1'; } _changed(); }),
          Slider(value: tenureValue, min: 1, max: _years ? 30 : 360, divisions: _years ? 29 : 359,
            onChanged: (value) { final count = value.round(); _months = _years ? count * 12 : count; _tenure.text = '$count'; _changed(); }),
          Text('${_months ~/ 12} ${l.emiYears} ${_months % 12} ${l.emiMonths} · $_months EMIs'),
          const SizedBox(height: 10), OutlinedButton.icon(onPressed: _pickMonth, icon: const Icon(Icons.calendar_month),
            label: Text('${l.emiFirstMonth}: ${DateFormat('MMM yyyy', locale).format(_first)}')),
        ])),
        if (input == null || result == null) _card(l.emiMode, Text(l.emiNoData)) else ...[
          BorderSweepCard(triggerKey: '${input.monthlyRatePct.numerator}/${input.monthlyRatePct.denominator}', child: Card(color: palette.resultPanel, child: Padding(padding: const EdgeInsets.all(18), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.emiYourMonthly, style: TextStyle(color: palette.resultOnPanel)),
              _animatedAmount(result.combinedEmiPaise, locale, Theme.of(context).textTheme.headlineMedium?.copyWith(color: palette.resultOnPanel, fontWeight: FontWeight.bold)),
              Text('${input.tenureMonths} ${l.emiMonths} · ${_percent(input.monthlyRatePct)}% ${l.emiPerMonth} ${l.emiLoanOnly}', style: TextStyle(color: palette.resultOnPanel)),
              Text('${l.emiLoanPart} ${_amount(result.loanEmiPaise, locale)} + ${l.emiExtraPart} ${_amount(result.extraInstalmentPaise, locale)}', style: TextStyle(color: palette.resultOnPanel)),
              const SizedBox(height: 8),
              Wrap(spacing: 18, runSpacing: 4, children: [for (final pair in [
                (l.emiTotalPrincipal, result.totalPrincipalPaise), (l.emiTotalInterest, result.totalInterestPaise), (l.emiTotalPayable, result.totalPayablePaise)])
                Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [Text(pair.$1, style: TextStyle(color: palette.resultOnPanel)), _animatedAmount(pair.$2, locale, TextStyle(color: palette.resultOnPanel, fontWeight: FontWeight.bold))])]),
              const SizedBox(height: 8), Text('${DateFormat('MMM yyyy', locale).format(_first)} → ${DateFormat('MMM yyyy', locale).format(DateTime(result.monthlyRows.last.year, result.monthlyRows.last.month))} · ${l.emiLoanFree}: ${DateFormat('MMM yyyy', locale).format(DateTime(result.monthlyRows.last.year, result.monthlyRows.last.month))}', style: TextStyle(color: palette.resultOnPanel)),
            ])))),
          _card(l.emiBreakup, Column(children: [
            SizedBox(width: 160, height: 160, child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: result.totalPayablePaise == BigInt.zero ? 1 : result.totalPrincipalPaise.toDouble() / result.totalPayablePaise.toDouble()),
              duration: ByajMotion.duration(context, const Duration(milliseconds: 350)), curve: ByajMotion.ease,
              builder: (_, ratio, child) => CustomPaint(painter: _Donut(ratio, palette.lend, palette.warning), child: child),
              child: Center(child: Text('${result.totalPayablePaise == BigInt.zero ? '0' : (result.totalInterestPaise.toDouble() * 100 / result.totalPayablePaise.toDouble()).toStringAsFixed(1)}%\n${l.emiInterest}', textAlign: TextAlign.center)))),
            const SizedBox(height: 8), Wrap(alignment: WrapAlignment.center, spacing: 14, runSpacing: 4, children: [
              Text('${l.emiPrincipal}: ${_amount(result.totalPrincipalPaise, locale)}', style: TextStyle(color: palette.lend)),
              Text('${l.emiInterest}: ${_amount(result.totalInterestPaise, locale)}', style: TextStyle(color: palette.warning)),
            ]),
            const SizedBox(height: 6),
            Text('${l.emiInterestCallout}: ${_amount(result.totalInterestPaise, locale)} · ${result.totalPrincipalPaise == BigInt.zero ? '0' : (result.totalInterestPaise.toDouble() * 100 / result.totalPrincipalPaise.toDouble()).toStringAsFixed(1)}%'),
          ])),
          _yearChart(result, locale, palette),
          _rateComparison(input, result, locale),
          _schedule(result, locale, person?.name),
          Card(child: ByajExpansion(title: Text(l.emiHow), padding: const EdgeInsets.all(12), children: [
            Text(l.emiFormula), Text('${_amount(result.loanEmiPaise, locale)} + ${formatMoney(input.extraAmountPaise, locale: locale)} ÷ ${input.tenureMonths} = ${_amount(result.combinedEmiPaise, locale)}'),
          ])),
        ],
      ]),
    );
  }

  Widget _animatedAmount(BigInt value, String locale, TextStyle? style) => value.bitLength < 62
    ? AnimatedRupeeText(value.toInt(), locale: locale, style: style)
    : Text(_amount(value, locale), style: style);

  Widget _yearChart(EmiResult result, String locale, ByajPalette palette) {
    final l = AppLocalizations.of(context);
    final years = result.yearlyRows;
    final selected = _selectedYear == null ? null : years.where((y) => y.year == _selectedYear).firstOrNull;
    return _card(l.emiYearChart, Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SizedBox(height: 155, child: LayoutBuilder(builder: (context, constraints) {
        final width = math.max(constraints.maxWidth, years.length * 42.0);
        return SingleChildScrollView(scrollDirection: Axis.horizontal, child: GestureDetector(
          onTapDown: (details) { final i = (details.localPosition.dx / (width / years.length)).floor().clamp(0, years.length - 1); setState(() => _selectedYear = years[i].year); },
          onHorizontalDragUpdate: (details) { final i = (details.localPosition.dx / (width / years.length)).floor().clamp(0, years.length - 1); setState(() => _selectedYear = years[i].year); },
          child: SizedBox(width: width, height: 155, child: TweenAnimationBuilder<double>(tween: Tween(begin: 0, end: 1),
            duration: ByajMotion.duration(context, ByajMotion.emphasis), curve: ByajMotion.ease,
            builder: (_, progress, child) => CustomPaint(painter: _YearChart(years, palette.lend, palette.warning, Theme.of(context).colorScheme.primary, _selectedYear, progress))))));
      })),
      if (selected != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(
        '${selected.year} · ${selected.monthCount} ${l.emiMonths}\n${l.emiPrincipal}: ${_amount(selected.principalPaise, locale)} · ${l.emiInterest}: ${_amount(selected.interestPaise, locale)}\n${l.emiClosing}: ${_amount(selected.closingPaise, locale)}')),
    ]));
  }

  Widget _rateComparison(EmiInput input, EmiResult result, String locale) {
    final l = AppLocalizations.of(context);
    final palette = ByajPalette.of(context);
    final scenarios = const EmiCalculator().compareRates(input);
    return _card(l.emiRateComparison, Column(children: [for (final scenario in scenarios)
      MotionPressable(child: ListTile(contentPadding: EdgeInsets.zero, dense: true,
        title: Text('${_percent(scenario.monthlyRatePct)}% / ${l.emiPerMonth}'),
        subtitle: Text('${_percent(scenario.annualNominalPct, 2)}% / ${l.emiPerYear}'),
        trailing: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(_amount(scenario.combinedEmiPaise, locale)),
          Text(scenario.deltaPaise == BigInt.zero ? l.emiCurrent :
            '${scenario.deltaPaise.isNegative ? '−' : '+'}${_amount(scenario.deltaPaise.abs(), locale)} / ${l.emiPerMonth}',
            style: TextStyle(color: scenario.deltaPaise.isNegative ? palette.lend : palette.borrow)),
        ]), onTap: () => _setRate(scenario.monthlyRatePct))),
    ]));
  }

  Widget _schedule(EmiResult result, String locale, String? name) {
    final l = AppLocalizations.of(context);
    final months = result.monthlyRows;
    final count = _allMonths ? months.length : math.min(24, months.length);
    Widget row(EmiMonth m) => SizedBox(width: 760, child: Row(children: [
      _cell('${m.number}', 45), _cell(DateFormat('MMM yyyy', locale).format(DateTime(m.year, m.month)), 105),
      _cell(_amount(m.openingPaise, locale), 122), _cell(_amount(m.emiPaise, locale), 122),
      _cell(_amount(m.principalPaise, locale), 122), _cell(_amount(m.interestPaise, locale), 122),
      _cell(_amount(m.closingPaise, locale), 122),
    ]));
    return _card(l.emiSchedule, Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _segment(!_monthlyView, l.emiYearly, l.emiMonthly, (yearly) => setState(() => _monthlyView = !yearly)),
      const SizedBox(height: 6),
      if (!_monthlyView) for (final year in result.yearlyRows)
        ByajExpansion(key: ValueKey('year-${year.year}'), title: Text('${year.year} · ${year.monthCount} ${l.emiMonths}'),
          subtitle: Text('${l.emiLoanPart}: ${_amount(year.emiPaise, locale)}\n${l.emiPrincipal}: ${_amount(year.principalPaise, locale)} · ${l.emiInterest}: ${_amount(year.interestPaise, locale)}\n${l.emiClosing}: ${_amount(year.closingPaise, locale)}'),
          children: [Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Column(children: [
            TweenAnimationBuilder<double>(tween: Tween(begin: 0, end: (year.paidPercent.toDouble() / 100).clamp(0.0, 1.0)),
              duration: ByajMotion.duration(context, ByajMotion.emphasis), builder: (_, value, child) => LinearProgressIndicator(value: value)),
            Text('${l.emiPaid}: ${_percent(year.paidPercent, 1)}%'),
          ])), for (final month in year.monthlyRows) ListTile(dense: true,
            title: Text(DateFormat('MMM yyyy', locale).format(DateTime(month.year, month.month))),
            subtitle: Text('${l.emiPrincipal}: ${_amount(month.principalPaise, locale)} · ${l.emiInterest}: ${_amount(month.interestPaise, locale)}'),
            trailing: Text(_amount(month.emiPaise, locale)))])
      else ...[
        SizedBox(height: 370, child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: SizedBox(width: 760,
          child: Column(children: [SizedBox(width: 760, child: Row(children: [
            _cell('#',45), _cell(l.emiFirstMonth,105), _cell(l.emiOpening,122), _cell(l.emiMode,122),
            _cell(l.emiPrincipal,122), _cell(l.emiInterest,122), _cell(l.emiClosing,122),
          ])), Expanded(child: ListView.builder(itemCount: count, itemBuilder: (context, index) => row(months[index])))])))),
        if (months.length > 24) TextButton(onPressed: () => setState(() => _allMonths = !_allMonths), child: Text(_allMonths ? l.emiShowFirst : '${l.emiShowAll} (${months.length})')),
      ],
    ]), trailing: IconButton(tooltip: l.exportCsv, icon: const Icon(Icons.download_outlined), onPressed: _busy ? null : () => _export(result, name)));
  }

  Widget _cell(String value, double width) => SizedBox(width: width, child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
    child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall)));
}

class _Donut extends CustomPainter {
  _Donut(this.ratio, this.principalColor, this.interestColor);
  final double ratio;
  final Color principalColor, interestColor;
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(10, 10, size.width - 20, size.height - 20);
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 16..color = principalColor;
    canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * ratio, false, paint);
    paint.color = interestColor;
    canvas.drawArc(rect, -math.pi / 2 + math.pi * 2 * ratio, math.pi * 2 * (1 - ratio), false, paint);
  }
  @override
  bool shouldRepaint(covariant _Donut old) => old.ratio != ratio || old.principalColor != principalColor || old.interestColor != interestColor;
}

class _YearChart extends CustomPainter {
  _YearChart(this.years, this.principalColor, this.interestColor, this.lineColor, this.selected, this.progress);
  final double progress;
  final List<EmiYear> years;
  final Color principalColor, interestColor, lineColor;
  final int? selected;
  @override
  void paint(Canvas canvas, Size size) {
    if (years.isEmpty) return;
    final maximum = years.fold<double>(0, (m, y) => math.max(m, math.max(y.emiPaise.toDouble(), y.closingPaise.toDouble())));
    final scale = maximum == 0 ? 0.0 : (size.height - 25) / maximum * progress;
    final step = size.width / years.length;
    final line = Path();
    for (var i = 0; i < years.length; i++) {
      final year = years[i], x = i * step + step / 2;
      final principalHeight = year.principalPaise.toDouble() * scale, interestHeight = year.interestPaise.toDouble() * scale;
      final bottom = size.height - 18;
      final width = math.min(22.0, step * .55);
      canvas.drawRect(Rect.fromLTWH(x - width / 2, bottom - principalHeight, width, principalHeight), Paint()..color = principalColor);
      canvas.drawRect(Rect.fromLTWH(x - width / 2, bottom - principalHeight - interestHeight, width, interestHeight), Paint()..color = interestColor);
      final y = bottom - year.closingPaise.toDouble() * scale;
      if (i == 0) { line.moveTo(x, y); } else { line.lineTo(x, y); }
      if (selected == year.year) canvas.drawCircle(Offset(x, y), 4, Paint()..color = lineColor);
      final painter = TextPainter(text: TextSpan(text: '${year.year}', style: TextStyle(color: lineColor, fontSize: 9)), textDirection: TextDirection.ltr)..layout();
      painter.paint(canvas, Offset(x - painter.width / 2, size.height - 14));
    }
    canvas.drawPath(line, Paint()..color = lineColor..style = PaintingStyle.stroke..strokeWidth = 2);
  }
  @override
  bool shouldRepaint(covariant _YearChart old) => old.progress != progress || old.years != years || old.selected != selected || old.principalColor != principalColor || old.interestColor != interestColor || old.lineColor != lineColor;
}
