import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../pure/essential/index.dart';
import '../util/uuid.dart';
import 'store_key.dart';

class SecureStore {
  SecureStore({
    required FlutterSecureStorage secureStorage,
    required List<String> allKeys,
  }) : _secureStorage = secureStorage,
       _allKeys = allKeys;

  factory SecureStore.convenience(List<String> allKeys) {
    return SecureStore(
      secureStorage: FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
        iOptions: IOSOptions(
          accessibility: KeychainAccessibility.first_unlock_this_device,
        ),
      ),
      allKeys: allKeys,
    );
  }

  final FlutterSecureStorage _secureStorage;
  final List<String> _allKeys;

  Future<String?> getString(SecureStoreStringValueKey key) {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    return _secureStorage.read(key: key.name);
  }

  Future<bool> setString(SecureStoreStringValueKey key, String value) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    try {
      await _secureStorage.write(key: key.name, value: value);
      return true;
    } catch (e) {
      Logger.e('Failed to write string secure storage: $e');
      return false;
    }
  }

  Future<bool> removeString(SecureStoreStringValueKey key) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    try {
      await _secureStorage.delete(key: key.name);
      return true;
    } catch (e) {
      Logger.e('Failed to delete string secure storage: $e');
      return false;
    }
  }

  Future<T?> getObject<T>(
    SecureStoreObjectValueKey key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    final jsonStr = await _secureStorage.read(key: key.name);
    if (jsonStr == null) return null;
    return fromJson(jsonDecode(jsonStr));
  }

  Future<bool> setObject(
    SecureStoreObjectValueKey key,
    Encodable object,
  ) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    try {
      await _secureStorage.write(
        key: key.name,
        value: jsonEncode(object.toJson()),
      );
      return true;
    } catch (e) {
      Logger.e('Failed to set object secure storage: $e');
      return false;
    }
  }

  Future<bool> setRawObject(SecureStoreObjectValueKey key, Map object) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    try {
      await _secureStorage.write(key: key.name, value: jsonEncode(object));
      return true;
    } catch (e) {
      Logger.e('Failed to set object secure storage: $e');
      return false;
    }
  }

  Future<bool> removeObject(SecureStoreObjectValueKey key) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    try {
      await _secureStorage.delete(key: key.name);
      return true;
    } catch (e) {
      Logger.e('Failed to delete object secure storage: $e');
      return false;
    }
  }

  Future<bool> removeKeys(List<SecureStoreKey> keys) async {
    final List<bool> futures = await Future.wait(
      keys.map((e) => e.name).map((key) => _remove(key)),
    );

    return futures.every((result) => result);
  }

  Future<bool> removeAll() async {
    try {
      await _secureStorage.deleteAll();
      return true;
    } catch (e) {
      Logger.e('Failed to delete object secure storage: $e');
      return false;
    }
  }

  // 디바이스 ID 관리 (단순화)
  Future<String> getPersistentDeviceId() async {
    const String persistentDeviceIdKey = 'persistent_device_id';

    try {
      // SecureStorage에서 확인
      String? deviceId = await _secureStorage.read(key: persistentDeviceIdKey);

      if (deviceId == null || deviceId.isEmpty) {
        // 없으면 새로 생성
        deviceId = deviceUuid.v8();
        await _secureStorage.write(key: persistentDeviceIdKey, value: deviceId);
        Logger.d('Generated new persistent device ID: $deviceId');
      } else {
        Logger.d('Retrieved existing persistent device ID: $deviceId');
      }

      return deviceId;
    } catch (e) {
      Logger.e(
        'Failed to get persistent device ID, generating new one: $e',
      );
      // SecureStorage 실패 시 새로 생성
      return deviceUuid.v8();
    }
  }

  Future<bool> _remove(String key) async {
    assert(_allKeys.contains(key), 'Invalid key: ${key}');

    try {
      await _secureStorage.delete(key: key);
      return true;
    } catch (e) {
      Logger.e('Failed to delete object secure storage: $e');
      return false;
    }
  }
}
