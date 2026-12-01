/// App-wide defaults and preferences.
///
/// Persisted as one JSON document in `flutter_secure_storage` rather than in a
/// database table: the loan schema was frozen at Milestone 3 and adding a
/// settings table would be a schema migration, and the approved dependency list
/// has no preferences package. Secure storage is already required for the PIN, so
/// the same hardware-backed store holds this small document.
library;

import 'dart:convert';

import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/state/secure_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';


const String settingsStorageKey = 'byaj.settings.v1';

/// Appearance preference. Stored as a wire string so a future value can never
/// crash an older install, and so the JSON document stays readable.
enum AppThemeMode {
  system('SYSTEM'),
  light('LIGHT'),
  dark('DARK');

  const AppThemeMode(this.wireName);

  final String wireName;

  static AppThemeMode fromWire(String wire) => AppThemeMode.values.firstWhere(
        (mode) => mode.wireName == wire,
        orElse: () => AppThemeMode.system,
      );

  ThemeMode get flutterMode => switch (this) {
        AppThemeMode.system => ThemeMode.system,
        AppThemeMode.light => ThemeMode.light,
        AppThemeMode.dark => ThemeMode.dark,
      };
}

class AppSettings {
  const AppSettings({
    this.languageCode,
    this.defaultRateMode = RateMode.monthlyRupees,
    this.defaultRounding = RoundingMode.none,
    this.biometricEnabled = false,
    this.themeMode = AppThemeMode.system,
  });

  /// `en`, `hi`, or `null` to follow the system locale.
  final String? languageCode;

  final RateMode defaultRateMode;
  final RoundingMode defaultRounding;

  /// System | Light | Dark.
  final AppThemeMode themeMode;

  /// Whether the fingerprint/face shortcut is offered alongside the PIN.
  final bool biometricEnabled;

  Locale? get locale =>
      languageCode == null ? null : Locale(languageCode!);

  AppSettings copyWith({
    String? languageCode,
    bool clearLanguage = false,
    RateMode? defaultRateMode,
    RoundingMode? defaultRounding,
    bool? biometricEnabled,
    AppThemeMode? themeMode,
  }) {
    return AppSettings(
      languageCode: clearLanguage ? null : (languageCode ?? this.languageCode),
      defaultRateMode: defaultRateMode ?? this.defaultRateMode,
      defaultRounding: defaultRounding ?? this.defaultRounding,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  Map<String, Object?> toJson() => {
        'languageCode': languageCode,
        'defaultRateMode': defaultRateMode.wireName,
        'defaultRounding': defaultRounding.wireName,
        'biometricEnabled': biometricEnabled,
        'themeMode': themeMode.wireName,
      };

  /// Falls back to the default for any field that is missing or unrecognised, so
  /// a settings document written by an older build can never crash the app.
  factory AppSettings.fromJson(Map<String, Object?> json) {
    T readEnum<T>(String key, T fallback, T Function(String) parse) {
      final raw = json[key];
      if (raw is! String) {
        return fallback;
      }
      try {
        return parse(raw);
      } on FormatException {
        return fallback;
      }
    }

    return AppSettings(
      languageCode: json['languageCode'] is String
          ? json['languageCode'] as String
          : null,
      defaultRateMode: readEnum('defaultRateMode', RateMode.monthlyRupees,
          RateMode.fromWire),
      defaultRounding: readEnum(
          'defaultRounding', RoundingMode.none, RoundingMode.fromWire),
      biometricEnabled:
          json['biometricEnabled'] is bool ? json['biometricEnabled'] as bool : false,
      themeMode: readEnum(
          'themeMode', AppThemeMode.system, AppThemeMode.fromWire),
      // `defaultInterestType`, `defaultCompoundingFreq` and
      // `defaultCompoundExemption` were dropped when compound interest was
      // removed. They are deliberately not read: an older settings document
      // still parses, the obsolete keys are just ignored.
    );
  }
}

class SettingsController extends StateNotifier<AppSettings> {
  SettingsController(this._storage) : super(const AppSettings()) {
    _load();
  }

  final SecureKeyValueStore _storage;
  bool _loaded = false;

  Future<void> _load() async {
    try {
      final raw = await _storage.readValue(settingsStorageKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, Object?>) {
          state = AppSettings.fromJson(decoded);
        }
      }
    } catch (_) {
      // Unreadable settings fall back to defaults; the ledger is unaffected.
    } finally {
      _loaded = true;
    }
  }

  Future<void> _persist() async {
    try {
      await _storage.writeValue(
        settingsStorageKey,
        jsonEncode(state.toJson()),
      );
    } catch (_) {
      // A write failure must not block the UI; settings simply stay in memory.
    }
  }

  Future<void> setLanguage(String? languageCode) async {
    state = languageCode == null
        ? state.copyWith(clearLanguage: true)
        : state.copyWith(languageCode: languageCode);
    await _persist();
  }

  Future<void> setDefaults({
    RateMode? rateMode,
    RoundingMode? rounding,
  }) async {
    state = state.copyWith(
      defaultRateMode: rateMode,
      defaultRounding: rounding,
    );
    await _persist();
  }

  Future<void> setThemeMode(AppThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _persist();
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    state = state.copyWith(biometricEnabled: enabled);
    await _persist();
  }

  /// Applies the preferences carried by a restored backup.
  ///
  /// Reads only the four keys a backup is allowed to hold, and only when the
  /// file actually declares them: `languageCode: null` means "follow the
  /// system" and must be applied, while an absent key means "this backup
  /// predates that preference" and must leave the device alone.
  ///
  /// `biometricEnabled` is deliberately not in the list. A backup is a file that
  /// leaves the device, so it carries no security state, and restoring one must
  /// never switch on a shortcut the current owner never enabled - nor switch off
  /// the PIN, which lives in the keystore and is not this controller's to touch.
  Future<void> applyRestoredSettings(Map<String, Object?> restored) async {
    var next = state;

    if (restored.containsKey('languageCode')) {
      final language = restored['languageCode'];
      next = language is String && language.trim().isNotEmpty
          ? next.copyWith(languageCode: language.trim())
          : next.copyWith(clearLanguage: true);
    }
    final themeMode = restored['themeMode'];
    if (themeMode is String) {
      next = next.copyWith(themeMode: AppThemeMode.fromWire(themeMode));
    }
    final rateMode = restored['defaultRateMode'];
    if (rateMode is String) {
      try {
        next = next.copyWith(defaultRateMode: RateMode.fromWire(rateMode));
      } on FormatException {
        // Unknown rate mode: keep the current default rather than reject the
        // whole restore over one preference.
      }
    }
    final rounding = restored['defaultRounding'];
    if (rounding is String) {
      try {
        next = next.copyWith(defaultRounding: RoundingMode.fromWire(rounding));
      } on FormatException {
        // As above.
      }
    }

    state = next;
    await _persist();
  }

  bool get isLoaded => _loaded;
}

final secureStorageProvider = Provider<SecureKeyValueStore>(
  // No `encryptedSharedPreferences:` argument on purpose: flutter_secure_storage
  // 10+ always uses EncryptedSharedPreferences and dropped the flag, while
  // `AndroidOptions()` with no arguments compiles on 9.x through 11.x.
  (ref) => SecureStorageStore(FlutterSecureStorage(aOptions: AndroidOptions())),
);

final settingsControllerProvider =
    StateNotifierProvider<SettingsController, AppSettings>(
  (ref) => SettingsController(ref.watch(secureStorageProvider)),
);

/// Selected UI language; `null` follows the system locale.
final appLocaleProvider = Provider<Locale?>(
  (ref) => ref.watch(settingsControllerProvider).locale,
);

/// Selected appearance, fed straight into `MaterialApp.themeMode`.
final themeModeProvider = Provider<ThemeMode>(
  (ref) => ref.watch(settingsControllerProvider).themeMode.flutterMode,
);
