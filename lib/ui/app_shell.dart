import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/calculator/calculator_modes_page.dart';
import '../features/ledger/ledger_page.dart';
import '../features/settings/settings_page.dart';
import '../l10n/app_localizations.dart';
import 'motion.dart';

/// Stable tab positions.
///
/// Named constants rather than bare integers: `_pages`, the `IndexedStack` and
/// the `NavigationBar` destinations all index by these, so reordering the tabs
/// is a one-line change here and nothing can silently point at the wrong tab.
class AppTab {
  const AppTab._();

  static const int calculator = 0;
  static const int ledger = 1;
  static const int settings = 2;
}

/// Three bottom-navigation tabs: Calculator, Ledger and Settings.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key, this.initialTab = AppTab.calculator});

  final int initialTab;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  late int _index = widget.initialTab;
  int _direction = 1;

  static const List<Widget> _pages = [
    CalculatorModesPage(), // AppTab.calculator
    LedgerPage(), //    AppTab.ledger
    SettingsPage(), //  AppTab.settings
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: TweenAnimationBuilder<double>(tween: Tween(end: _index.toDouble()),
        duration: ByajMotion.duration(context, ByajMotion.standard), curve: ByajMotion.ease,
        builder: (context, value, child) {
          final progress = (1 - (value - _index).abs()).clamp(0.0, 1.0);
          return Opacity(opacity: progress, child: Transform.translate(
            offset: Offset(_direction * 10 * (1 - progress), 0), child: child));
        }, child: IndexedStack(index: _index, children: _pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() { _direction = index >= _index ? 1 : -1; _index = index; }),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.calculate_outlined),
            selectedIcon: TweenAnimationBuilder<double>(tween: Tween(begin: .85, end: 1), duration: ByajMotion.duration(context, ByajMotion.standard), curve: ByajMotion.pop, builder: (_, v, child) => Transform.scale(scale: v, child: child), child: const Icon(Icons.calculate)),
            label: l10n.tabCalculator,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: TweenAnimationBuilder<double>(tween: Tween(begin: .85, end: 1), duration: ByajMotion.duration(context, ByajMotion.standard), curve: ByajMotion.pop, builder: (_, v, child) => Transform.scale(scale: v, child: child), child: const Icon(Icons.menu_book)),
            label: l10n.tabLedger,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: TweenAnimationBuilder<double>(tween: Tween(begin: .85, end: 1), duration: ByajMotion.duration(context, ByajMotion.standard), curve: ByajMotion.pop, builder: (_, v, child) => Transform.scale(scale: v, child: child), child: const Icon(Icons.settings)),
            label: l10n.tabSettings,
          ),
        ],
      ),
    );
  }
}
