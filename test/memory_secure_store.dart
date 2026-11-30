import 'package:byaj_book/state/secure_store.dart';

/// In-memory stand-in for the keystore, so PIN tests never touch a platform
/// channel.
class MemorySecureStore implements SecureKeyValueStore {
  MemorySecureStore([Map<String, String>? seed]) {
    if (seed != null) {
      values.addAll(seed);
    }
  }

  final Map<String, String> values = {};

  int writes = 0;
  int deletes = 0;

  @override
  Future<String?> readValue(String key) async => values[key];

  @override
  Future<void> writeValue(String key, String value) async {
    writes++;
    values[key] = value;
  }

  @override
  Future<void> deleteValue(String key) async {
    deletes++;
    values.remove(key);
  }
}
