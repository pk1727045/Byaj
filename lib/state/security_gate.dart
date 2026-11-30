/// The single gate in front of every action that weakens security.
///
/// Turning biometric unlock off, replacing the PIN and removing the PIN all
/// require the current PIN first. Routing them through one function keeps the
/// two rules that are easy to get wrong in three places:
///  * a cancelled prompt (`null`) is a refusal, never a success;
///  * when no PIN is configured there is nothing to verify, so the action is
///    allowed instead of becoming permanently unreachable.
library;

import 'lock_controller.dart';

/// Returns `true` only when [pin] proves the user may weaken the lock.
Future<bool> confirmPin(LockController lock, String? pin) async {
  if (pin == null) {
    return false;
  }
  if (!lock.hasPin) {
    return true;
  }
  return lock.checkPin(pin);
}
