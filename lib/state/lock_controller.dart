/// Optional app lock: 4-digit PIN plus an opt-in biometric shortcut.
///
/// The PIN lives only in the platform keystore through
/// `flutter_secure_storage`. Biometrics never unlock the data - the database
/// has no passphrase - they only skip the PIN prompt. Re-arming is delayed by
/// a short grace period so that handing off to WhatsApp, dialling, or picking
/// a backup file does not throw the user back to the PIN screen.
///
/// The lock state machine is written out explicitly (`isLocked`,
/// `isAuthenticating`, `lastBackgroundedAt`) because the obvious shortcut
/// produces an infinite prompt loop: Android fires `inactive` -> `resumed`
/// every time the system BiometricPrompt sheet opens and closes, so any code
/// that treats `inactive` as "went to background" re-locks the app and
/// re-triggers the prompt the moment the sheet dismisses.
library;

import 'package:byaj_book/state/settings_controller.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

/// Thrown when the supplied current PIN does not match the stored one.
class LockException implements Exception {
  const LockException(this.reason);

  final String reason;

  @override
  String toString() => 'LockException($reason)';
}

@immutable
class LockState {
  const LockState({
    this.isLocked = false,
    this.isAuthenticating = false,
    this.awaitingManualBiometric = false,
  });

  /// True while the app must show the lock screen.
  final bool isLocked;

  /// True while a `local_auth` prompt is on screen. Nothing may re-lock,
  /// re-arm or re-prompt during this window.
  final bool isAuthenticating;

  /// Set after a biometric attempt was cancelled or failed, so the lock screen
  /// stops prompting on its own and waits for an explicit "Use Fingerprint"
  /// tap or for the PIN.
  final bool awaitingManualBiometric;

  LockState copyWith({
    bool? isLocked,
    bool? isAuthenticating,
    bool? awaitingManualBiometric,
  }) =>
      LockState(
        isLocked: isLocked ?? this.isLocked,
        isAuthenticating: isAuthenticating ?? this.isAuthenticating,
        awaitingManualBiometric:
            awaitingManualBiometric ?? this.awaitingManualBiometric,
      );
}

class LockController extends Notifier<LockState> {
  static const String pinKey = 'byaj.pin.v1';

  static const int pinLength = 4;

  /// Background time shorter than this does not re-arm the lock.
  static const Duration gracePeriod = Duration(seconds: 30);

  /// When the app last really went to the background, or `null` once handled.
  DateTime? _lastBackgroundedAt;

  bool _hasPin = false;
  bool _initialised = false;

  /// Depth of an in-flight export/import handoff. Nested because a restore can
  /// open a second system sheet on top of the first.
  int _handoffDepth = 0;

  static bool isValidPin(String pin) =>
      pin.length == pinLength && int.tryParse(pin) != null;

  @override
  LockState build() {
    // Start unlocked: the very first frame decides whether a PIN exists.
    Future.microtask(initialize);
    return const LockState();
  }

  bool get hasPin => _hasPin;

  bool get isLocked => state.isLocked;

  bool get isAuthenticating => state.isAuthenticating;

  /// True while the app has handed off to the share sheet or the document
  /// picker. Both background the app, and a slow save can outlast the grace
  /// period, so the re-arm is suspended for the duration.
  bool get isHandingOff => _handoffDepth > 0;

  /// Suspends the background re-arm while a system sheet is open.
  ///
  /// Exporting a backup and picking one to import are exactly the flows that
  /// must survive: they put the app behind Android's share or file UI, which
  /// fires `paused` -> `resumed`, and re-locking halfway through a restore would
  /// interrupt a database write.
  void beginHandoff() => _handoffDepth++;

  /// Resumes normal re-arming and drops any clock started while handing off.
  void endHandoff() {
    if (_handoffDepth == 0) {
      return;
    }
    _handoffDepth--;
    if (_handoffDepth == 0) {
      _lastBackgroundedAt = null;
    }
  }

  Future<void> initialize() async {
    try {
      final stored = await ref.read(secureStorageProvider).readValue(pinKey);
      _hasPin = stored != null;
    } catch (_) {
      // The keystore is unreadable (cleared data, unsupported device,
      // provider failure). The PIN cannot be verified either way, so locking
      // here would only lock the user out of their own book permanently. The
      // PIN is a screen lock, not encryption - fail open and stay usable.
      _hasPin = false;
    }
    _initialised = true;
    state = state.copyWith(isLocked: _hasPin);
  }

  /// Compares [pin] with the stored one **without** unlocking.
  ///
  /// Security gates (turn biometric unlock off, replace the PIN, remove the
  /// PIN) verify through this so that proving the PIN never silently changes
  /// the lock state as a side effect.
  Future<bool> checkPin(String pin) async {
    final stored = await ref.read(secureStorageProvider).readValue(pinKey);
    return stored != null && _constantTimeEquals(stored, pin);
  }

  /// Verifies [pin] and unlocks when it matches. Returns `false` for a wrong
  /// PIN and leaves the lock armed.
  Future<bool> verifyPin(String pin) async {
    if (!await checkPin(pin)) {
      return false;
    }
    _unlock();
    return true;
  }

  Future<void> setPin(String pin) async {
    if (!isValidPin(pin)) {
      throw const LockException('invalid pin');
    }
    await ref.read(secureStorageProvider).writeValue(pinKey, pin);
    _hasPin = true;
    _unlock();
  }

  Future<void> changePin({
    required String currentPin,
    required String newPin,
  }) async {
    final stored = await ref.read(secureStorageProvider).readValue(pinKey);
    if (stored == null || !_constantTimeEquals(stored, currentPin)) {
      throw const LockException('wrong current pin');
    }
    await setPin(newPin);
  }

  Future<void> clearPin({required String currentPin}) async {
    final stored = await ref.read(secureStorageProvider).readValue(pinKey);
    if (stored != null && !_constantTimeEquals(stored, currentPin)) {
      throw const LockException('wrong current pin');
    }
    await ref.read(secureStorageProvider).deleteValue(pinKey);
    _hasPin = false;
    _unlock();
  }

  /// The single place the lock is released, so "unlocked" always means the
  /// same thing: not locked, not authenticating, grace clock cleared.
  void _unlock() {
    _lastBackgroundedAt = null;
    state = const LockState();
  }

  Future<bool> biometricsAvailable() async {
    final auth = LocalAuthentication();
    if (!await auth.isDeviceSupported()) {
      return false;
    }
    return auth.canCheckBiometrics;
  }

  /// Prompts for a fingerprint. Returns `true` only on a successful match.
  ///
  /// Re-entrant and rebuild-safe: while a prompt is up, or once the app is
  /// already unlocked, this is a no-op - which is what stops the loop.
  Future<bool> unlockWithBiometrics(String reason) async {
    if (state.isAuthenticating || !state.isLocked) {
      return false;
    }
    if (!await biometricsAvailable()) {
      return false;
    }
    // Second check: `biometricsAvailable` awaited, so state may have moved.
    if (state.isAuthenticating || !state.isLocked) {
      return false;
    }

    state = state.copyWith(isAuthenticating: true);
    try {
      final auth = LocalAuthentication();
      // local_auth 3.x takes these as direct parameters; the 2.x
      // `AuthenticationOptions` object is gone.
      //
      // `persistAcrossBackgrounding` stays false on purpose: it makes the
      // plugin retry the prompt on its own when the app foregrounds, which is
      // a second, independent way to loop.
      final ok = await auth.authenticate(
        localizedReason: reason,
        biometricOnly: true,
        persistAcrossBackgrounding: false,
      );
      if (ok) {
        _unlock();
        return true;
      }
      // Cancelled or no match: stop prompting automatically. The lock screen
      // shows a manual "Use Fingerprint" button and the PIN field.
      state = state.copyWith(
        isAuthenticating: false,
        awaitingManualBiometric: true,
      );
      return false;
    } catch (_) {
      state = state.copyWith(
        isAuthenticating: false,
        awaitingManualBiometric: true,
      );
      return false;
    } finally {
      // Defensive: a throw out of `local_auth` must never leave the app
      // believing a prompt is still up, or it could never prompt again.
      if (state.isAuthenticating) {
        state = state.copyWith(isAuthenticating: false);
      }
    }
  }

  /// Called on `AppLifecycleState.paused` / `hidden` only - never `inactive`.
  ///
  /// While a biometric prompt is up the app is not really backgrounded, so the
  /// grace clock must not start either.
  void notePaused() {
    // Mid-handoff the "pause" is the share sheet or file picker opening, not
    // the user walking away, so the grace clock must not start either.
    if (state.isAuthenticating || _handoffDepth > 0) {
      return;
    }
    _lastBackgroundedAt = DateTime.now();
  }

  /// Called on `AppLifecycleState.resumed`.
  void noteResumed() {
    // Mid-prompt: the resume is the BiometricPrompt sheet closing, not the
    // user coming back. Touch nothing.
    if (state.isAuthenticating) {
      return;
    }
    // Mid-handoff: the resume is the system sheet closing. Stay unlocked, and
    // clear the clock so the sheet's own duration is not counted as absence.
    if (_handoffDepth > 0) {
      _lastBackgroundedAt = null;
      return;
    }
    if (!_hasPin || !_initialised) {
      // The keystore read has not returned yet; [initialize] will lock.
      _lastBackgroundedAt = null;
      return;
    }
    final backgroundedAt = _lastBackgroundedAt;
    _lastBackgroundedAt = null;
    if (backgroundedAt == null) {
      return;
    }
    if (DateTime.now().difference(backgroundedAt) >= gracePeriod) {
      state = state.copyWith(isLocked: true, awaitingManualBiometric: false);
    }
  }

  /// The process is going away; drop the grace clock so a stale timestamp
  /// cannot re-lock immediately on the next launch.
  void noteDetached() {
    if (state.isAuthenticating) {
      return;
    }
    _handoffDepth = 0;
    _lastBackgroundedAt = null;
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) {
      return false;
    }
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}

final lockControllerProvider =
    NotifierProvider<LockController, LockState>(LockController.new);
