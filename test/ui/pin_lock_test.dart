import 'dart:convert';

import 'package:byaj_book/features/settings/settings_page.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/state/lock_controller.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:byaj_book/ui/lock_screen.dart';
import 'package:byaj_book/ui/pin_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../memory_secure_store.dart';

Widget _app(Widget home, List<Override> overrides) => ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

/// Stands in for `main.dart`'s lock/unlock swap.
class _LockHarness extends ConsumerWidget {
  const _LockHarness();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locked = ref.watch(lockControllerProvider).isLocked;
    return locked
        ? const LockScreen()
        : const Scaffold(body: Center(child: Text('UNLOCKED')));
  }
}

/// Tall viewport so every Settings row is on screen and tappable.
void _useTallScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Finder biometricSwitch() => find.byType(Switch);

Finder pinTile() => find.ancestor(
      of: find.byIcon(Icons.pin_outlined),
      matching: find.byType(ListTile),
    );

MemorySecureStore _storeWithPin(String pin) =>
    MemorySecureStore({LockController.pinKey: pin});

void main() {
  group('PinField', () {
    testWidgets('reports the PIN on the fourth digit and not before',
        (tester) async {
      final completed = <String>[];
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: Center(
              child: SizedBox(
                width: 180,
                child: PinField(label: 'PIN', onComplete: completed.add),
              ),
            ),
          ),
          const [],
        ),
      );

      await tester.enterText(find.byType(TextField), '12');
      expect(completed, isEmpty);
      await tester.enterText(find.byType(TextField), '123');
      expect(completed, isEmpty);
      await tester.enterText(find.byType(TextField), '1234');
      expect(completed, ['1234']);
    });

    testWidgets('is wired as a four-digit obscured numeric field',
        (tester) async {
      await tester.pumpWidget(
        _app(
          const Scaffold(body: Center(child: PinField(label: 'PIN'))),
          const [],
        ),
      );

      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.maxLength, PinField.length);
      expect(field.obscureText, isTrue);
      expect(field.keyboardType, TextInputType.number);
      expect(field.inputFormatters, isNotNull);

      // Run the field's own formatter chain over hostile input.
      final hostile = const TextEditingValue(
        text: '1a2b3c4d5e6',
        selection: TextSelection.collapsed(offset: 11),
      );
      final filtered = field.inputFormatters!.fold<TextEditingValue>(
        hostile,
        (value, formatter) =>
            formatter.formatEditUpdate(TextEditingValue.empty, value),
      );
      expect(filtered.text, '1234');
      expect(PinField.isValid(filtered.text), isTrue);
      expect(PinField.isValid('12345'), isFalse);
      expect(PinField.isValid('12a4'), isFalse);
    });
  });

  group('lock screen', () {
    testWidgets('unlocks on the fourth correct digit, with no submit button',
        (tester) async {
      await tester.pumpWidget(
        _app(
          const _LockHarness(),
          [secureStorageProvider.overrideWithValue(_storeWithPin('1234'))],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LockScreen), findsOneWidget);
      // The manual Unlock button is gone: the fourth digit is the trigger.
      expect(find.byType(FilledButton), findsNothing);

      await tester.enterText(find.byType(TextField), '1234');
      await tester.pumpAndSettle();

      expect(find.text('UNLOCKED'), findsOneWidget);
      expect(find.byType(LockScreen), findsNothing);
    });

    testWidgets('wrong entry starts a finite horizontal shake', (tester) async {
      await tester.pumpWidget(_app(const _LockHarness(), [
        secureStorageProvider.overrideWithValue(_storeWithPin('1234')),
      ]));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '0000');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      final transforms = tester.widgetList<Transform>(find.descendant(
        of: find.byType(PinField), matching: find.byType(Transform)));
      expect(transforms.any((t) => t.transform.storage[12].abs() > .01), isTrue);
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
    });

    testWidgets('a wrong PIN errors and clears the field for an instant retry',
        (tester) async {
      await tester.pumpWidget(
        _app(
          const _LockHarness(),
          [secureStorageProvider.overrideWithValue(_storeWithPin('1234'))],
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), '0000');
      await tester.pumpAndSettle();
      await tester.pump();

      expect(find.byType(LockScreen), findsOneWidget);
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.controller!.text, isEmpty,
          reason: 'the four digits are cleared, no backspacing needed');
      expect(field.decoration!.errorText, isNotNull);

      // ...and the right PIN works straight after the clear.
      await tester.enterText(find.byType(TextField), '1234');
      await tester.pumpAndSettle();
      expect(find.text('UNLOCKED'), findsOneWidget);
    });
  });

  group('settings security gates', () {
    testWidgets('remove without a PIN shows a message, not a prompt', (tester) async {
      _useTallScreen(tester);
      await tester.pumpWidget(_app(const SettingsPage(), [
        secureStorageProvider.overrideWithValue(MemorySecureStore()),
      ]));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove PIN'));
      await tester.pump();
      expect(find.text('No PIN is set'), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Current PIN'), findsNothing);
      await tester.tap(biometricSwitch());
      await tester.pump();
      expect(tester.widget<Switch>(biometricSwitch()).value, isFalse);
    });

    testWidgets('removal verifies the PIN and disables biometrics', (tester) async {
      _useTallScreen(tester);
      final store = MemorySecureStore({
        LockController.pinKey: '1234',
        settingsStorageKey: jsonEncode(const AppSettings(biometricEnabled: true).toJson()),
      });
      await tester.pumpWidget(_app(const SettingsPage(), [
        secureStorageProvider.overrideWithValue(store),
      ]));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove PIN'));
      await tester.pumpAndSettle();
      expect(find.text('Current PIN'), findsOneWidget);
      await tester.enterText(find.byType(TextField).last, '0000');
      await tester.pumpAndSettle();
      expect(store.values[LockController.pinKey], '1234');
      await tester.tap(find.text('Remove PIN'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '1234');
      await tester.pumpAndSettle();
      expect(store.values.containsKey(LockController.pinKey), isFalse);
      expect(tester.widget<Switch>(biometricSwitch()).value, isFalse);
    });

    testWidgets('turning Biometric Unlock off needs the current PIN',
        (tester) async {
      _useTallScreen(tester);
      final store = MemorySecureStore({
        LockController.pinKey: '1234',
        settingsStorageKey:
            jsonEncode(const AppSettings(biometricEnabled: true).toJson()),
      });
      await tester.pumpWidget(
        _app(const SettingsPage(), [
          secureStorageProvider.overrideWithValue(store),
        ]),
      );
      await tester.pumpAndSettle();

      expect(biometricSwitch(), findsOneWidget);
      expect(tester.widget<Switch>(biometricSwitch()).value, isTrue);

      await tester.tap(biometricSwitch());
      await tester.pumpAndSettle();

      // A PIN prompt stands between the tap and the switch flipping.
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(tester.widget<Switch>(biometricSwitch()).value, isTrue);

      await tester.enterText(find.byType(TextField).last, '0000');
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(tester.widget<Switch>(biometricSwitch()).value, isTrue,
          reason: 'a wrong PIN leaves Biometric Unlock on');

      await tester.tap(biometricSwitch());
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '1234');
      await tester.pumpAndSettle();

      expect(tester.widget<Switch>(biometricSwitch()).value, isFalse);
    });

    testWidgets('cancelling the PIN prompt leaves Biometric Unlock on',
        (tester) async {
      _useTallScreen(tester);
      final store = MemorySecureStore({
        LockController.pinKey: '1234',
        settingsStorageKey:
            jsonEncode(const AppSettings(biometricEnabled: true).toJson()),
      });
      await tester.pumpWidget(
        _app(const SettingsPage(), [
          secureStorageProvider.overrideWithValue(store),
        ]),
      );
      await tester.pumpAndSettle();

      await tester.tap(biometricSwitch());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(tester.widget<Switch>(biometricSwitch()).value, isTrue);
    });

    testWidgets('changing the PIN asks for the old one first',
        (tester) async {
      _useTallScreen(tester);
      final store = _storeWithPin('1234');
      await tester.pumpWidget(
        _app(const SettingsPage(), [
          secureStorageProvider.overrideWithValue(store),
        ]),
      );
      await tester.pumpAndSettle();

      expect(pinTile(), findsOneWidget);
      await tester.tap(pinTile());
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget,
          reason: 'the old-PIN prompt comes first');
      expect(find.byType(TextField), findsOneWidget);

      await tester.enterText(find.byType(TextField).last, '0000');
      await tester.pumpAndSettle();

      expect(store.values[LockController.pinKey], '1234',
          reason: 'a wrong old PIN changes nothing');
      expect(find.byType(AlertDialog), findsNothing);

      // Right old PIN -> the New PIN / Confirm step.
      await tester.tap(pinTile());
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '1234');
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      final fields = find.byType(TextField);
      expect(fields, findsNWidgets(2));

      await tester.enterText(fields.at(0), '5678');
      await tester.pumpAndSettle();
      await tester.enterText(fields.at(1), '5678');
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(store.values[LockController.pinKey], '5678');
    });

    testWidgets('with no PIN yet, setting one skips the old-PIN step',
        (tester) async {
      _useTallScreen(tester);
      final store = MemorySecureStore();
      await tester.pumpWidget(
        _app(const SettingsPage(), [
          secureStorageProvider.overrideWithValue(store),
        ]),
      );
      await tester.pumpAndSettle();

      await tester.tap(pinTile());
      await tester.pumpAndSettle();

      // Straight to New PIN + Confirm, no verification step.
      expect(find.byType(TextField), findsNWidgets(2));
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), '2468');
      await tester.pumpAndSettle();
      await tester.enterText(fields.at(1), '2468');
      await tester.pumpAndSettle();

      expect(store.values[LockController.pinKey], '2468');
    });

    testWidgets('mismatched confirmation is refused', (tester) async {
      _useTallScreen(tester);
      final store = MemorySecureStore();
      await tester.pumpWidget(
        _app(const SettingsPage(), [
          secureStorageProvider.overrideWithValue(store),
        ]),
      );
      await tester.pumpAndSettle();

      await tester.tap(pinTile());
      await tester.pumpAndSettle();
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), '2468');
      await tester.pumpAndSettle();
      await tester.enterText(fields.at(1), '1357');
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget,
          reason: 'the dialog stays open');
      expect(store.values.containsKey(LockController.pinKey), isFalse);
    });
  });
}
