import 'package:byaj_book/features/emi/emi_page.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:byaj_book/ui/motion.dart';
import 'calculator_page.dart';

/// Keeps both calculators alive while switching modes or app tabs.
class CalculatorModesPage extends StatefulWidget {
  const CalculatorModesPage({super.key});
  @override
  State<CalculatorModesPage> createState() => _CalculatorModesPageState();
}

class _CalculatorModesPageState extends State<CalculatorModesPage> {
  bool _simple = true;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(children: [
      SafeArea(bottom: false, child: Padding(padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
        child: SizedBox(width: double.infinity, child: SegmentedButton<bool>(
          segments: [ButtonSegment(value: true, label: Text(l10n.simpleInterestMode, maxLines: 1, overflow: TextOverflow.ellipsis)),
            ButtonSegment(value: false, label: Text(l10n.emiMode))],
          selected: {_simple}, showSelectedIcon: false,
          onSelectionChanged: (value) => setState(() => _simple = value.first))))),
      Expanded(child: TweenAnimationBuilder<double>(tween: Tween(end: _simple ? 0 : 1),
        duration: ByajMotion.duration(context, ByajMotion.standard), curve: ByajMotion.ease,
        builder: (_, value, child) { final progress = (1 - (value - (_simple ? 0 : 1)).abs()).clamp(0.0, 1.0);
          return Opacity(opacity: progress, child: Transform.translate(offset: Offset(0, 10 * (1 - progress)), child: child)); },
        child: IndexedStack(index: _simple ? 0 : 1, children: const [CalculatorPage(), EmiPage()]))),
    ]);
  }
}
