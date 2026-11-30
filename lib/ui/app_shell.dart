import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/calculator/calculator_page.dart';
import '../features/history/history_page.dart';
import '../features/ledger/ledger_page.dart';
import '../features/settings/settings_page.dart';
import '../l10n/app_localizations.dart';

/// Stable tab positions.
///
/// Named constants rather than bare integers: `_pages`, the `IndexedStack` and
/// the `NavigationBar` destinations all index by these, so reordering the tabs
/// is a one-line change here and nothing can silently point at the wrong tab.
class AppTab {
  const AppTab._();

  static const int calculator = 0;
  static const int ledger = 1;
  static const int history = 2;
  static const int settings = 3;
}

/// The four bottom-navigation tabs, in order: Calculator, Ledger, History,
/// Settings. There are exactly four screens at the top level; everything else
/// is reached from inside them.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key, this.initialTab = AppTab.calculator});

  final int initialTab;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  late int _index = widget.initialTab;

  static const List<Widget> _pages = [
    CalculatorPage(), // AppTab.calculator
    LedgerPage(), //    AppTab.ledger
    HistoryPage(), //   AppTab.history
    SettingsPage(), //  AppTab.settings
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.calculate_outlined),
            selectedIcon: const Icon(Icons.calculate),
            label: l10n.tabCalculator,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: l10n.tabLedger,
          ),
          NavigationDestination(
            icon: const Icon(Icons.history_outlined),
            selectedIcon: const Icon(Icons.history),
            label: l10n.tabHistory,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: l10n.tabSettings,
          ),
        ],
      ),
    );
  }
}
