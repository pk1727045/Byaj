import 'package:byaj_book/state/lock_controller.dart';
import 'package:byaj_book/state/security_gate.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../memory_secure_store.dart';

/// PIN rules and the security gate, against an in-memory keystore.
void main() {
  late MemorySecureStore store;
  late ProviderContainer container;

  ProviderContainer build({MemorySecureStore? withStore}) {
    store = withStore ?? MemorySecureStore();
    final built = ProviderContainer(
      overrides: [secureStorageProvider.overrideWithValue(store)],
    );
    addTearDown(built.dispose);
    return built;
  }

  /// Lets the controller's start-up read of the keystore land.
  ///
  /// Reading the state first is what forces the notifier to build; the loop then
  /// drains the microtask chain that `initialize()` runs behind
  /// `Future.microtask`.
  Future<void> settle() async {
    container.read(lockControllerProvider);
    for (var i = 0; i < 10; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  LockController lockOf(ProviderContainer c) =>
      c.read(lockControllerProvider.notifier);

  test('a fresh install has no PIN and is not locked', () async {
    container = build();
    await settle();
    expect(lockOf(container).hasPin, isFalse);
    expect(container.read(lockControllerProvider).isLocked, isFalse);
  });

  test('a stored PIN locks the app on start-up', () async {
    container = build(
      withStore: MemorySecureStore({LockController.pinKey: '1234'}),
    );
    await settle();
    expect(lockOf(container).hasPin, isTrue);
    expect(container.read(lockControllerProvider).isLocked, isTrue);
  });

  test('setPin stores exactly four digits and disarms the current session',
      () async {
    container = build();
    await settle();
    await lockOf(container).setPin('4821');
    expect(store.values[LockController.pinKey], '4821');
    expect(lockOf(container).hasPin, isTrue);
    expect(container.read(lockControllerProvider).isLocked, isFalse);
  });

  test('a PIN that is not exactly four digits is refused', () async {
    container = build();
    await settle();
    for (final bad in ['123', '12345', '', '12ab']) {
      expect(LockController.isValidPin(bad), isFalse, reason: bad);
      await expectLater(
        lockOf(container).setPin(bad),
        throwsA(isA<LockException>()),
        reason: bad,
      );
    }
    expect(store.values.containsKey(LockController.pinKey), isFalse);
  });

  test('checkPin verifies without unlocking', () async {
    container = build(
      withStore: MemorySecureStore({LockController.pinKey: '1234'}),
    );
    await settle();
    final lock = lockOf(container);

    expect(await lock.checkPin('1234'), isTrue);
    expect(await lock.checkPin('4321'), isFalse);
    // Verifying is not unlocking: the gate must not let the user in.
    expect(container.read(lockControllerProvider).isLocked, isTrue);
  });

  test('verifyPin unlocks on a match and refuses a wrong PIN', () async {
    container = build(
      withStore: MemorySecureStore({LockController.pinKey: '1234'}),
    );
    await settle();
    final lock = lockOf(container);

    expect(await lock.verifyPin('0000'), isFalse);
    expect(container.read(lockControllerProvider).isLocked, isTrue);

    expect(await lock.verifyPin('1234'), isTrue);
    expect(container.read(lockControllerProvider).isLocked, isFalse);
  });

  test('clearPin refuses a wrong PIN and keeps the stored one', () async {
    container = build(
      withStore: MemorySecureStore({LockController.pinKey: '1234'}),
    );
    await settle();
    await expectLater(
      lockOf(container).clearPin(currentPin: '0000'),
      throwsA(isA<LockException>()),
    );
    expect(store.values[LockController.pinKey], '1234');
    expect(lockOf(container).hasPin, isTrue);

    await lockOf(container).clearPin(currentPin: '1234');
    expect(store.values.containsKey(LockController.pinKey), isFalse);
    expect(lockOf(container).hasPin, isFalse);
  });

  group('the re-arm and loop guards', () {
    test('biometric unlock is a no-op while the app is not locked', () async {
      container = build();
      await settle();
      final lock = lockOf(container);
      expect(container.read(lockControllerProvider).isLocked, isFalse);

      // The guard fires before any plugin call, which is what stops a prompt
      // from being started twice.
      expect(await lock.unlockWithBiometrics('test'), isFalse);
      expect(container.read(lockControllerProvider).isAuthenticating, isFalse);
    });

    test('a short background trip stays inside the 30 second grace period',
        () async {
      container = build(
        withStore: MemorySecureStore({LockController.pinKey: '1234'}),
      );
      await settle();
      final lock = lockOf(container);
      expect(container.read(lockControllerProvider).isLocked, isTrue);

      expect(await lock.verifyPin('1234'), isTrue);
      expect(container.read(lockControllerProvider).isLocked, isFalse);

      // Sharing a PDF or answering a call fires paused -> resumed in well under
      // the grace period, and must not throw the user back to the PIN screen.
      lock.notePaused();
      lock.noteResumed();
      expect(container.read(lockControllerProvider).isLocked, isFalse);
    });

    test('a resume with no matching pause never re-locks', () async {
      container = build(
        withStore: MemorySecureStore({LockController.pinKey: '1234'}),
      );
      await settle();
      final lock = lockOf(container);
      await lock.verifyPin('1234');
      lock.noteResumed();
      expect(container.read(lockControllerProvider).isLocked, isFalse);
    });
  });

  group('the security gate', () {
    test('a cancelled prompt is a refusal', () async {
      container = build(
        withStore: MemorySecureStore({LockController.pinKey: '1234'}),
      );
      await settle();
      expect(await confirmPin(lockOf(container), null), isFalse);
    });

    test('a wrong PIN is a refusal', () async {
      container = build(
        withStore: MemorySecureStore({LockController.pinKey: '1234'}),
      );
      await settle();
      expect(await confirmPin(lockOf(container), '0000'), isFalse);
    });

    test('the current PIN opens the gate', () async {
      container = build(
        withStore: MemorySecureStore({LockController.pinKey: '1234'}),
      );
      await settle();
      expect(await confirmPin(lockOf(container), '1234'), isTrue);
    });

    test('with no PIN configured the gate is open, not stuck', () async {
      container = build();
      await settle();
      expect(lockOf(container).hasPin, isFalse);
      expect(await confirmPin(lockOf(container), 'anything'), isTrue);
    });
  });
}
