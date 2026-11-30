/// Optional app lock: 4-digit PIN plus an opt-in biometric shortcut.
///
/// The PIN lives only in the platform keystore through
/// `flutter_secure_storage`. Biometrics never unlock the data - the database
/// has no passphrase - they only skip the PIN prompt. Re-arming is delayed by
/// a short grace period so that handing off to WhatsApp, dialling, or picking
/// a backup file does not throw the user back to the PIN screen.
library;

import 'package:byaj_book/state/settings_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

/// Thrown when the supplied current PIN does not match the stored one.
class LockException implements Exception {
  const LockException(this.reason);

  final String reason;

  @override
  String toString() => 'LockException($reason)';
}

/// `state` is `true` while the app must show the PIN screen.
class LockController extends Notifier<bool> {
  static const String pinKey = 'byaj.pin.v1';

  static const int pinLength = 4;

  /// Background time shorter than this does not re-arm the lock.
  static const Duration gracePeriod = Duration(seconds: 30);

  DateTime? _pausedAt;
  bool _hasPin = false;
  bool _initialised = false;

  static bool isValidPin(String pin) =>
      pin.length == pinLength && int.tryParse(pin) != null;

  @override
  bool build() {
    // Start unlocked: the very first frame decides whether a PIN exists.
    Future.microtask(initialize);
    return false;
  }

  bool get hasPin => _hasPin;

  Future<void> initialize() async {
    try {
      final stored = await ref.read(secureStorageProvider).read(key: pinKey);
      _hasPin = stored != null;
    } catch (_) {
      // The keystore is unreadable (cleared data, unsupported device,
      // provider failure). The PIN cannot be verified either way, so locking
      // here would only lock the user out of their own book permanently. The
      // PIN is a screen lock, not encryption - fail open and stay usable.
      _hasPin = false;
    }
    state = _hasPin;
    _initialised = true;
  }

  Future<bool> verifyPin(String pin) async {
    final stored = await ref.read(secureStorageProvider).read(key: pinKey);
    if (stored == null || !_constantTimeEquals(stored, pin)) {
      return false;
    }
    state = false;
    return true;
  }

  Future<void> setPin(String pin) async {
    if (!isValidPin(pin)) {
      throw const LockException('invalid pin');
    }
    await ref.read(secureStorageProvider).write(key: pinKey, value: pin);
    _hasPin = true;
    state = false;
  }

  Future<void> changePin({
    required String currentPin,
    required String newPin,
  }) async {
    final stored = await ref.read(secureStorageProvider).read(key: pinKey);
    if (stored == null || !_constantTimeEquals(stored, currentPin)) {
      throw const LockException('wrong current pin');
    }
    await setPin(newPin);
  }

  Future<void> clearPin({required String currentPin}) async {
    final stored = await ref.read(secureStorageProvider).read(key: pinKey);
    if (stored != null && !_constantTimeEquals(stored, currentPin)) {
      throw const LockException('wrong current pin');
    }
    await ref.read(secureStorageProvider).delete(key: pinKey);
    _hasPin = false;
    state = false;
  }

  Future<bool> biometricsAvailable() async {
    final auth = LocalAuthentication();
    if (!await auth.isDeviceSupported()) {
      return false;
    }
    return auth.canCheckBiometrics;
  }

  Future<bool> unlockWithBiometrics(String reason) async {
    if (!await biometricsAvailable()) {
      return false;
    }
    final auth = LocalAuthentication();
    // local_auth 3.x takes these as direct parameters; the 2.x
    // `AuthenticationOptions` object is gone.
    final ok = await auth.authenticate(
      localizedReason: reason,
      biometricOnly: true,
      persistAcrossBackgrounding: true,
    );
    if (ok) {
      state = false;
    }
    return ok;
  }

  /// Called when the app goes to the background; the re-arm decision is made
  /// on resume, when the elapsed time is actually known.
  void notePaused() {
    _pausedAt = DateTime.now();
  }

  /// Called on resume. Without a PIN, or inside the grace period, the lock
  /// stays open.
  void noteResumed() {
    if (!_hasPin) {
      return;
    }
    final pausedAt = _pausedAt;
    if (!_initialised) {
      // The keystore read has not returned yet; [initialize] will lock.
      return;
    }
    if (pausedAt == null ||
        DateTime.now().difference(pausedAt) >= gracePeriod) {
      state = true;
    }
    _pausedAt = null;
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
    NotifierProvider<LockController, bool>(LockController.new);
