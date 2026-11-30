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
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';


const String settingsStorageKey = 'byaj.settings.v1';

class AppSettings {
  const AppSettings({
    this.languageCode,
    this.defaultRateMode = RateMode.monthlyRupees,
    this.defaultInterestType = InterestType.simple,
    this.defaultCompoundingFreq = CompoundingFrequency.yearly,
    this.defaultCompoundExemption = false,
    this.defaultRounding = RoundingMode.none,
    this.biometricEnabled = false,
  });

  /// `en`, `hi`, or `null` to follow the system locale.
  final String? languageCode;

  final RateMode defaultRateMode;
  final InterestType defaultInterestType;
  final CompoundingFrequency defaultCompoundingFreq;
  final bool defaultCompoundExemption;
  final RoundingMode defaultRounding;

  /// Whether the fingerprint/face shortcut is offered alongside the PIN.
  final bool biometricEnabled;

  Locale? get locale =>
      languageCode == null ? null : Locale(languageCode!);

  AppSettings copyWith({
    String? languageCode,
    bool clearLanguage = false,
    RateMode? defaultRateMode,
    InterestType? defaultInterestType,
    CompoundingFrequency? defaultCompoundingFreq,
    bool? defaultCompoundExemption,
    RoundingMode? defaultRounding,
    bool? biometricEnabled,
  }) {
    return AppSettings(
      languageCode: clearLanguage ? null : (languageCode ?? this.languageCode),
      defaultRateMode: defaultRateMode ?? this.defaultRateMode,
      defaultInterestType: defaultInterestType ?? this.defaultInterestType,
      defaultCompoundingFreq:
          defaultCompoundingFreq ?? this.defaultCompoundingFreq,
      defaultCompoundExemption:
          defaultCompoundExemption ?? this.defaultCompoundExemption,
      defaultRounding: defaultRounding ?? this.defaultRounding,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    );
  }

  Map<String, Object?> toJson() => {
        'languageCode': languageCode,
        'defaultRateMode': defaultRateMode.wireName,
        'defaultInterestType': defaultInterestType.wireName,
        'defaultCompoundingFreq': defaultCompoundingFreq.wireName,
        'defaultCompoundExemption': defaultCompoundExemption,
        'defaultRounding': defaultRounding.wireName,
        'biometricEnabled': biometricEnabled,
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
      defaultInterestType: readEnum(
          'defaultInterestType', InterestType.simple, InterestType.fromWire),
      defaultCompoundingFreq: readEnum('defaultCompoundingFreq',
          CompoundingFrequency.yearly, CompoundingFrequency.fromWire),
      defaultCompoundExemption: json['defaultCompoundExemption'] is bool
          ? json['defaultCompoundExemption'] as bool
          : false,
      defaultRounding: readEnum(
          'defaultRounding', RoundingMode.none, RoundingMode.fromWire),
      biometricEnabled:
          json['biometricEnabled'] is bool ? json['biometricEnabled'] as bool : false,
    );
  }
}

class SettingsController extends StateNotifier<AppSettings> {
  SettingsController(this._storage) : super(const AppSettings()) {
    _load();
  }

  final FlutterSecureStorage _storage;
  bool _loaded = false;

  Future<void> _load() async {
    try {
      final raw = await _storage.read(key: settingsStorageKey);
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
      await _storage.write(
        key: settingsStorageKey,
        value: jsonEncode(state.toJson()),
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
    InterestType? interestType,
    CompoundingFrequency? compoundingFreq,
    bool? compoundExemption,
    RoundingMode? rounding,
  }) async {
    state = state.copyWith(
      defaultRateMode: rateMode,
      defaultInterestType: interestType,
      defaultCompoundingFreq: compoundingFreq,
      defaultCompoundExemption: compoundExemption,
      defaultRounding: rounding,
    );
    await _persist();
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    state = state.copyWith(biometricEnabled: enabled);
    await _persist();
  }

  bool get isLoaded => _loaded;
}

final secureStorageProvider = Provider<FlutterSecureStorage>(
  // No `encryptedSharedPreferences:` argument on purpose: flutter_secure_storage
  // 10+ always uses EncryptedSharedPreferences and dropped the flag, while
  // `AndroidOptions()` with no arguments compiles on 9.x through 11.x.
  (ref) => FlutterSecureStorage(aOptions: AndroidOptions()),
);

final settingsControllerProvider =
    StateNotifierProvider<SettingsController, AppSettings>(
  (ref) => SettingsController(ref.watch(secureStorageProvider)),
);

/// Selected UI language; `null` follows the system locale.
final appLocaleProvider = Provider<Locale?>(
  (ref) => ref.watch(settingsControllerProvider).locale,
);
