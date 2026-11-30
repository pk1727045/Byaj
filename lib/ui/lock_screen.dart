import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/lock_controller.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'pin_field.dart';
import 'theme.dart';

/// PIN entry shown whenever the app is locked.
///
/// There is no submit button: the fourth digit verifies immediately. A
/// fingerprint is offered automatically exactly once per lock; after a cancel or
/// a failed match the screen stops prompting and waits for the user to tap "Use
/// Fingerprint" or type the PIN - re-prompting on every rebuild is what used to
/// loop forever.
class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  final _controller = TextEditingController();
  String? _error;

  /// Guards the one automatic biometric prompt for the lifetime of this widget,
  /// so a rebuild (theme change, locale change, keyboard opening) can never fire
  /// another one.
  bool _autoPrompted = false;

  /// Guards auto-submit, so the fourth digit cannot verify twice.
  bool _verifying = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _autoPrompt());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _autoPrompt() async {
    if (_autoPrompted || !mounted) {
      return;
    }
    _autoPrompted = true;
    final settings = ref.read(settingsControllerProvider);
    if (!settings.biometricEnabled) {
      return;
    }
    await _tryBiometrics();
  }

  Future<void> _tryBiometrics() async {
    if (!mounted) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    await ref
        .read(lockControllerProvider.notifier)
        .unlockWithBiometrics(l10n.unlockApp);
  }

  /// Runs as soon as the fourth digit lands.
  Future<void> _submit(String pin) async {
    if (_verifying || !mounted) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(lockControllerProvider.notifier);
    if (!PinField.isValid(pin)) {
      setState(() => _error = l10n.pinInvalid);
      return;
    }
    setState(() {
      _verifying = true;
      _error = null;
    });
    final ok = await controller.verifyPin(pin);
    if (!mounted) {
      return;
    }
    if (ok) {
      // The app swaps this screen for the ledger; nothing left to update.
      return;
    }
    if (!mounted) {
      return;
    }
    // The retry path first, the buzz second: showing the error and handing back
    // an empty field must never wait on a peripheral. The controller is cleared
    // outside `setState` because it notifies the text field on its own.
    setState(() {
      _error = l10n.wrongPin;
      _verifying = false;
    });
    _controller.clear();
    try {
      await HapticFeedback.mediumImpact();
    } catch (_) {
      // A haptic that cannot play (unsupported device, no platform handler) is
      // cosmetic; the retry is already ready.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = ByajPalette.of(context);
    final settings = ref.watch(settingsControllerProvider);
    final lock = ref.watch(lockControllerProvider);
    final busy = lock.isAuthenticating;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_outline, size: 44, color: palette.neutral),
                const SizedBox(height: 12),
                Text(l10n.appTitle, style: ByajTypography.title),
                const SizedBox(height: 8),
                Text(l10n.enterPinToUnlock, style: ByajTypography.caption),
                const SizedBox(height: 20),
                SizedBox(
                  width: 180,
                  child: PinField(
                    controller: _controller,
                    autofocus: true,
                    label: l10n.enterPin,
                    errorText: _error,
                    onComplete: _submit,
                  ),
                ),
                if (settings.biometricEnabled) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 180,
                    child: OutlinedButton.icon(
                      // Disabled while a prompt is up, so a double tap cannot
                      // start a second one.
                      onPressed: busy ? null : _tryBiometrics,
                      icon: busy
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.fingerprint, size: 18),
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
