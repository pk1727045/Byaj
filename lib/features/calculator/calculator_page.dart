import 'package:byaj_book/ui/motion.dart';
import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/services/file_share.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../ui/format.dart';
import '../../ui/money_input.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../ledger/loan_form_page.dart';
import 'calculator_history_page.dart';

/// Simple-interest calculator.
///
/// It runs the same [InterestSpec] engine as the ledger, so the figure shown
/// here is the figure the book would keep. Compound interest is not offered
/// anywhere in the app any more.
class CalculatorPage extends ConsumerStatefulWidget {
  const CalculatorPage({super.key});

  @override
  ConsumerState<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends ConsumerState<CalculatorPage> {
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();

  DateTime _givenDate = dateOnlyFrom(DateTime.now());
  DateTime _returnDate = dateOnlyFrom(DateTime.now());
  RateMode _rateMode = RateMode.monthlyRupees;

  /// The last successfully calculated result, or `null` before CALCULATE.
  _Result? _result;
  int _resetTurns = 0;
  String? _dateError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final settings = ref.read(settingsControllerProvider);
      if (!mounted) {
        return;
      }
      setState(() => _rateMode = settings.defaultRateMode);
    });
  }

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  String get _dateFormatPattern => 'dd - MM (MMM) - yyyy';

  String _formatDate(DateTime date) {
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat(_dateFormatPattern, locale).format(date);
  }

  Future<void> _pickDate({required bool given}) async {
    final initial = given ? _givenDate : _returnDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.utc(1900),
      lastDate: DateTime.utc(2200),
    );
    if (picked == null || !mounted) {
      return;
    }
    setState(() {
      if (given) {
        _givenDate = dateOnlyFrom(picked);
      } else {
        _returnDate = dateOnlyFrom(picked);
      }
      _dateError = null;
      _result = null;
    });
  }

  void _reset() {
    HapticFeedback.selectionClick();
    setState(() {
      _resetTurns--;
      _principalController.clear();
      _rateController.clear();
      _givenDate = dateOnlyFrom(DateTime.now());
      _returnDate = dateOnlyFrom(DateTime.now());
      _dateError = null;
      _result = null;
    });
  }

  /// CALCULATE: show the result and remember it.
  Future<void> _calculate() => _run(record: true);

  /// Runs the engine over the current field values.
  ///
  /// [record] is false when the inputs came from a saved calculation that is
  /// already in the history, so loading one back does not write a second copy.
  Future<void> _run({required bool record}) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final principal = parseGroupedRupees(_principalController.text);
    final rateScaled = parseRateToScaled(_rateController.text);

    if (principal == null || principal <= 0) {
      setState(() {
        _result = null;
        _dateError = null;
      });
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.errorAmountNotPositive)),
      );
      return;
    }
    if (rateScaled == null || rateScaled < 0) {
      setState(() {
        _result = null;
        _dateError = null;
      });
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorRateNegative)));
      return;
    }
    if (_returnDate.isBefore(_givenDate)) {
      setState(() {
        _result = null;
        _dateError = l10n.errorReturnBeforeGiven;
      });
      return;
    }

    final spec = InterestSpec(
      rateScaled: rateScaled,
      rateMode: _rateMode,
      interestType: InterestType.simple,
    );
    final period = periodBetween(_givenDate, _returnDate);
    final interest = spec.interestBetweenPaise(
      BigInt.from(principal),
      _givenDate,
      _returnDate,
    );
    final rounding = ref.read(settingsControllerProvider).defaultRounding;
    // Rounding is applied once, to the displayed total, never to the accrual.
    final total = applyRoundingToPaise(principal + interest.toInt(), rounding);

    final result = _Result(
      principalPaise: principal,
      interestPaise: interest.toInt(),
      totalPaise: total,
      period: period,
      givenDate: _givenDate,
      returnDate: _returnDate,
      rateScaled: rateScaled,
      rateMode: _rateMode,
    );
    setState(() {
      _dateError = null;
      _result = result;
    });

    if (record) {
      await _record(result);
    }
  }

  /// Writes a successful calculation to the history table.
  ///
  /// Best-effort on purpose: the figure is already on screen, and a failure to
  /// save a scratch note must never undo the calculation the user asked for.
  /// Double-tapped CALCULATE is deduplicated in the repository, against the
  /// newest row only.
  Future<void> _record(_Result result) async {
    final repository = ref.read(repositoryProvider);
    try {
      await repository.saveCalculation(
        principalPaise: result.principalPaise,
        rateScaled: result.rateScaled,
        rateMode: result.rateMode,
        givenDate: result.givenDate,
        returnDate: result.returnDate,
        durationYears: result.period.years,
        durationMonths: result.period.months,
        durationDays: result.period.days,
        interestPaise: result.interestPaise,
        totalPaise: result.totalPaise,
      );
    } catch (_) {
      // Nothing to tell the user: the calculation itself succeeded.
    }
  }

  /// Opens the saved calculations and, when one is picked, puts its inputs back
  /// in the fields and re-runs the engine so the result panel, Share and
  /// Save-to-Book are immediately usable again.
  Future<void> _openHistory() async {
    final navigator = Navigator.of(context);
    final picked = await navigator.push<CalculatorHistoryRow>(
      ByajPageRoute<CalculatorHistoryRow>(
        builder: (_) => const CalculatorHistoryPage(),
      ),
    );
    if (picked == null || !mounted) {
      return;
    }
    // Grouped on the way in, so the field shows `5,00,000` straight away rather
    // than waiting for the next keystroke to reformat it.
    _principalController.text =
        formatRupeeInput(paiseToInputString(picked.principalPaise));
    _rateController.text = rateToInputString(picked.rateScaled);
    try {
      _givenDate = parseDateKey(picked.givenDate);
      _returnDate = parseDateKey(picked.returnDate);
    } on FormatException {
      return;
    }
    _rateMode = RateMode.fromWire(picked.rateMode);
    await _run(record: false);
  }

  String _shareText(_Result result) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final annual = result.rateMode == RateMode.annualPercent;
    return [
      l10n.appTitle,
      '',
      '${l10n.principal}: ${formatMoney(result.principalPaise, locale: locale)}',
      '${l10n.rate}: ${rateToInputString(result.rateScaled)}% '
          '${annual ? l10n.annualPercent : l10n.monthlyRupees}',
      '${l10n.givenDate}: '
          '${formatDate(result.givenDate, locale: locale)}',
      '${l10n.returnDate}: '
          '${formatDate(result.returnDate, locale: locale)}',
      '${l10n.calcDurationLabel}: ${l10n.calcDuration(
        result.period.years,
        result.period.months,
        result.period.days,
      )}',
      '${l10n.totalInterest}: ${formatMoney(result.interestPaise, locale: locale)}',
      '${l10n.totalAmount}: ${formatMoney(result.totalPaise, locale: locale)}',
    ].join('\n');
  }

  Future<void> _share(_Result result) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await FileSharer.shareText(
        content: _shareText(result),
        fileName: 'byaj-interest.txt',
        subject: l10n.appTitle,
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
    }
  }

  Future<void> _saveToBook(_Result result) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final saved = await Navigator.push<bool>(
      context,
      ByajPageRoute<bool>(
        builder: (_) => LoanFormPage(
          presetPrincipalPaise: result.principalPaise,
          presetRateScaled: result.rateScaled,
          presetRateMode: result.rateMode,
          presetStartDate: result.givenDate,
        ),
      ),
    );
    if (saved == true) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.loanSaved)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final annual = _rateMode == RateMode.annualPercent;
    final result = _result;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabCalculator),
        actions: [
          IconButton(
            tooltip: l10n.reset,
            icon: ByajActionFeedback(trigger: _resetTurns, child:
              MicroAnimatedIcon(turns: _resetTurns.toDouble(), icon: const Icon(Icons.refresh))),
            onPressed: _reset,
          ),
          IconButton(
            tooltip: l10n.calcHistory,
            icon: const Icon(Icons.history),
            onPressed: _openHistory,
          ),
        ],
      ),
      // The list scrolls and the trailing padding clears the keyboard, so the
      // CALCULATE button and the result panel stay reachable on small screens.
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 48),
        children: [
          TextField(
            controller: _principalController,
            decoration: InputDecoration(
              labelText: l10n.principalAmount,
              prefixText: '\u20B9 ',
            ),
            style: ByajTypography.principalInput,
            textAlign: TextAlign.center,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            // One formatter, applied to the digits only: it never sees its own
            // commas as invalid input, which is what used to cap the field at
            // four digits.
            inputFormatters: const [IndianCurrencyFormatter()],
            textInputAction: TextInputAction.next,
            onChanged: (_) => setState(() => _result = null),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _rateController,
            decoration: InputDecoration(
              labelText: annual ? l10n.interestPerYear : l10n.interestPerMonth,
              suffixText: annual ? '%' : '\u20B9/\u20B9100',
            ),
            style: ByajTypography.amount,
            textAlign: TextAlign.center,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            ],
            textInputAction: TextInputAction.next,
            onChanged: (_) => setState(() => _result = null),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.center,
            child: TextButton.icon(
              onPressed: () => setState(() {
                _rateMode =
                    annual ? RateMode.monthlyRupees : RateMode.annualPercent;
                _result = null;
              }),
              icon: const Icon(Icons.swap_horiz, size: 18),
              label: Text(
                annual ? l10n.switchToMonthly : l10n.switchToAnnual,
                style: ByajTypography.caption,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _DateField(
            label: l10n.givenDate,
            text: _formatDate(_givenDate),
            onTap: () => _pickDate(given: true),
          ),
          const SizedBox(height: 14),
          _DateField(
            label: l10n.returnDate,
            text: _formatDate(_returnDate),
            errorText: _dateError,
            onTap: () => _pickDate(given: false),
          ),
          const SizedBox(height: 22),
          PrimaryButton(
            label: l10n.calculate,
            icon: Icons.calculate,
            onPressed: _calculate,
          ),
          if (result != null) ...[
            const SizedBox(height: 18),
            BorderSweepCard(triggerKey: result, child: StaggeredFadeSlide(index: 0, child: _ResultPanel(
              result: result,
              locale: locale,
              onShare: () => _share(result),
              onSave: () => _saveToBook(result),
            ))),
          ],
        ],
      ),
    );
  }
}

/// One calculated outcome, frozen at the moment CALCULATE was pressed.
class _Result {
  const _Result({
    required this.principalPaise,
    required this.interestPaise,
    required this.totalPaise,
    required this.period,
    required this.givenDate,
    required this.returnDate,
    required this.rateScaled,
    required this.rateMode,
  });

  final int principalPaise;
  final int interestPaise;
  final int totalPaise;
  final PeriodBetween period;
  final DateTime givenDate;
  final DateTime returnDate;
  final int rateScaled;
  final RateMode rateMode;
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.text,
    required this.onTap,
    this.errorText,
  });

  final String label;
  final String text;
  final VoidCallback onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    // InputDecorator + InkWell rather than a read-only TextField: a TextField
    // would need a TextEditingController that this stateless widget has nowhere
    // to dispose, and the decorator gives the identical outlined look.
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: InputDecorator(
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.calendar_month, size: 20),
          errorText: errorText,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
                style: ByajTypography.amountSmall,
              ),
            ),
            const Icon(Icons.arrow_drop_down, size: 20),
          ],
        ),
      ),
    );
  }
}

/// High-contrast result card.
///
/// Uses the palette's dedicated panel colours rather than the theme surface, so
/// the numbers stay crisp in both Light and Dark mode.
class _ResultPanel extends StatelessWidget {
  const _ResultPanel({
    required this.result,
    required this.locale,
    required this.onShare,
    required this.onSave,
  });

  final _Result result;
  final String locale;
  final VoidCallback onShare;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = ByajPalette.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.resultPanel,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Row(
                  label: l10n.calcDurationLabel,
                  value: l10n.calcDuration(
                    result.period.years,
                    result.period.months,
                    result.period.days,
                  ),
                  color: palette.resultOnPanel,
                ),
                _Row(
                  label: l10n.totalInterest,
                  value: formatMoney(result.interestPaise, locale: locale), amountPaise: result.interestPaise, locale: locale,
                  color: palette.resultOnPanel,
                  emphasize: true,
                ),
                _Row(
                  label: l10n.totalAmount,
                  value: formatMoney(result.totalPaise, locale: locale), amountPaise: result.totalPaise, locale: locale,
                  color: palette.resultOnPanel,
                  emphasize: true,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              IconButton.filledTonal(
                onPressed: onShare,
                icon: const Icon(Icons.share),
                tooltip: l10n.shareStatement,
              ),
              const SizedBox(height: 8),
              IconButton.filledTonal(
                onPressed: onSave,
                icon: const Icon(Icons.bookmark_add_outlined),
                tooltip: l10n.saveToBook,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    required this.color,
    this.emphasize = false,
    this.amountPaise,
    this.locale = 'en',
  });

  final String label;
  final String value;
  final int? amountPaise;
  final String locale;
  final Color color;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: amountPaise == null ? Text('$label : $value',
        style: (emphasize ? ByajTypography.amount : ByajTypography.label).copyWith(color: color))
        : AnimatedRupeeText(amountPaise!, locale: locale, prefix: '$label : ',
          style: (emphasize ? ByajTypography.amount : ByajTypography.label).copyWith(color: color)),
    );
  }
}
