import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/lock_controller.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'theme.dart';
import 'widgets.dart';

/// PIN entry shown whenever the app is locked.
class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _tryBiometrics());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _tryBiometrics() async {
    final settings = ref.read(settingsControllerProvider);
    if (!settings.biometricEnabled || !mounted) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    await ref
        .read(lockControllerProvider.notifier)
        .unlockWithBiometrics(l10n.unlockApp);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(lockControllerProvider.notifier);
    final pin = _controller.text;
    if (!LockController.isValidPin(pin)) {
      setState(() => _error = l10n.pinInvalid);
      return;
    }
    final ok = await controller.verifyPin(pin);
    if (!mounted) {
      return;
    }
    setState(() {
      _error = ok ? null : l10n.wrongPin;
      if (ok) {
        _controller.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final biometricEnabled =
        ref.watch(settingsControllerProvider).biometricEnabled;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline,
                    size: 44, color: ByajColors.neutral),
                const SizedBox(height: 12),
                Text(l10n.appTitle, style: ByajTypography.title),
                const SizedBox(height: 20),
                SizedBox(
                  width: 180,
                  child: TextField(
                    controller: _controller,
                    autofocus: true,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    maxLength: LockController.pinLength,
                    textAlign: TextAlign.center,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: l10n.enterPin,
                      counterText: '',
                      errorText: _error,
                    ),
                    onSubmitted: (_) => _submit(),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: 180,
                  child: FilledButton(
                    onPressed: _submit,
                    child: Text(l10n.unlock),
                  ),
                ),
                if (biometricEnabled) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 180,
                    child: OutlinedButton.icon(
                      onPressed: _tryBiometrics,
                      icon: const Icon(Icons.fingerprint, size: 18),
                      label: Text(l10n.biometricUnlock),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
