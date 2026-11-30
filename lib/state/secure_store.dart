/// The key/value surface the app lock and the settings document need.
///
/// `flutter_secure_storage` is the production implementation. Wrapping it behind
/// three methods keeps the plugin's per-platform option objects out of the
/// controllers, and lets tests drive the lock with an in-memory map instead of a
/// platform channel.
library;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract interface class SecureKeyValueStore {
  Future<String?> readValue(String key);

  Future<void> writeValue(String key, String value);

  Future<void> deleteValue(String key);
}

/// Hardware-backed implementation: the Android keystore through
/// EncryptedSharedPreferences.
class SecureStorageStore implements SecureKeyValueStore {
  SecureStorageStore(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> readValue(String key) => _storage.read(key: key);

  @override
  Future<void> writeValue(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> deleteValue(String key) => _storage.delete(key: key);
}
