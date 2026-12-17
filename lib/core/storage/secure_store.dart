import 'dart:convert';

import 'package:bank_provita/core/entities/saved_account.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstraksi penyimpanan aman agar mudah di-fake saat test.
abstract interface class KeyValueStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class FlutterSecureKeyValueStore implements KeyValueStore {
  new([FlutterSecureStorage? storage])
    : _storage =
          storage ??
          const FlutterSecureStorage(
            // Tidak ikut cadangan iCloud maupun pindah ke perangkat lain.
            iOptions: IOSOptions(accessibility: KeychainAccessibility.unlocked_this_device),
          );
  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);
  @override
  Future<void> write(String key, String value) => _storage.write(key: key, value: value);
  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

/// Implementasi in-memory untuk test.
class MemoryKeyValueStore implements KeyValueStore {
  final Map<String, String> data = {};
  @override
  Future<String?> read(String key) async => data[key];
  @override
  Future<void> write(String key, String value) async => data[key] = value;
  @override
  Future<void> delete(String key) async => data.remove(key);
}

final keyValueStoreProvider = Provider<KeyValueStore>((ref) => FlutterSecureKeyValueStore());

final secureStoreProvider = Provider<SecureStore>((ref) => SecureStore(ref.watch(keyValueStoreProvider)));

/// Token & akun terakhir disimpan di Keychain / Keystore. Password tidak pernah
/// disimpan.
class SecureStore {
  new(this._store);
  final KeyValueStore _store;

  static const _token = 'auth_token';
  static const _savedAccount = 'saved_account';

  Future<String?> readToken() => _store.read(_token);
  Future<void> writeToken(String token) => _store.write(_token, token);
  Future<void> deleteToken() => _store.delete(_token);

  Future<SavedAccount?> readSavedAccount() async {
    final raw = await _store.read(_savedAccount);
    if (raw == null) return null;
    try {
      return SavedAccount.tryParse(jsonDecode(raw));
    } on FormatException {
      return null;
    }
  }

  Future<void> writeSavedAccount(SavedAccount account) =>
      _store.write(_savedAccount, jsonEncode(account.toJson()));
  Future<void> deleteSavedAccount() => _store.delete(_savedAccount);

  Future<void> clear() async {
    await deleteToken();
    await deleteSavedAccount();
  }
}
