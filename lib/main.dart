import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'l10n/app_localizations.dart';
import 'state/lock_controller.dart';
import 'state/settings_controller.dart';
import 'ui/app_shell.dart';
import 'ui/lock_screen.dart';
import 'ui/motion.dart';
import 'ui/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // `intl` ships only en_US date symbols until this runs; every other locale
  // throws LocaleDataException from DateFormat. The book formats dates in
  // Hindi as well as English (ui/format.dart and the PDF statements), so the
  // full table is installed before the first frame.
  await initializeDateFormatting();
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
    // `inactive` is deliberately absent. Android fires inactive -> resumed
    // every time the system BiometricPrompt sheet opens and closes, so
    // treating it as a backgrounding re-arms the lock and re-triggers the
    // prompt in a loop. Only a real pause/hidden starts the grace-period
    // clock; see LockController for the matching guards.
    final controller = ref.read(lockControllerProvider.notifier);
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        controller.notePaused();
      case AppLifecycleState.detached:
        controller.noteDetached();
      case AppLifecycleState.resumed:
        controller.noteResumed();
      case AppLifecycleState.inactive:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final locked = ref.watch(lockControllerProvider).isLocked;

    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: ref.watch(themeModeProvider),
      locale: ref.watch(appLocaleProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Builder(builder: (context) => ByajLockHandoff(locked: locked,
        lockScreen: const LockScreen(), app: const AppShell())),
    );
  }
}
