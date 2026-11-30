import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'l10n/app_localizations.dart';
import 'state/lock_controller.dart';
import 'state/settings_controller.dart';
import 'ui/app_shell.dart';
import 'ui/lock_screen.dart';
import 'ui/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: ByajBookApp()));
}

class ByajBookApp extends ConsumerStatefulWidget {
  const ByajBookApp({super.key});

  @override
  ConsumerState<ByajBookApp> createState() => _ByajBookAppState();
}

/// Watches the app lifecycle so the optional lock re-arms only after the
/// 30-second grace period - sharing a PDF or picking a backup file must not
/// throw the user back to the PIN screen.
class _ByajBookAppState extends ConsumerState<ByajBookApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = ref.read(lockControllerProvider.notifier);
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        controller.notePaused();
      case AppLifecycleState.resumed:
        controller.noteResumed();
      case AppLifecycleState.inactive:
        // Transitions through inactive on the way to and from paused; the
        // pause/resume pair is what carries the grace-period timing.
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final locked = ref.watch(lockControllerProvider);

    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      locale: ref.watch(appLocaleProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: locked ? const LockScreen() : const AppShell(),
    );
  }
}
