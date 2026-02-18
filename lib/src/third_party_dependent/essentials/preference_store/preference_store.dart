import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../pure/essential/index.dart';
import 'store_key.dart';

class PreferenceStore {
  PreferenceStore({
    required SharedPreferences prefs,
    required List<String> allKeys,
  }) : _prefs = prefs,
       _allKeys = allKeys;

  late SharedPreferences _prefs;
  late final List<String> _allKeys;

  int? getInt(PreferenceStoreIntValueKey key) {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    return _prefs.getInt(key.name);
  }

  Future<bool> setInt(PreferenceStoreIntValueKey key, int value) {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.setInt [${key.name}] = $value');
    return _prefs.setInt(key.name, value);
  }

  Future<bool> removeInt(PreferenceStoreIntValueKey key) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.removeInt [${key.name}]');
    return await _prefs.remove(key.name);
  }

  bool? getBool(PreferenceStoreBoolValueKey key) {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    return _prefs.getBool(key.name);
  }

  Future<bool> setBool(PreferenceStoreBoolValueKey key, bool value) {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.setBool [${key.name}] = $value');
    return _prefs.setBool(key.name, value);
  }

  Future<bool> removeBool(PreferenceStoreBoolValueKey key) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.removeBool [${key.name}]');
    return await _prefs.remove(key.name);
  }

  String? getString(PreferenceStoreStringValueKey key) {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    return _prefs.getString(key.name);
  }

  Future<bool> setString(PreferenceStoreStringValueKey key, String value) {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.setString [${key.name}] = $value');
    return _prefs.setString(key.name, value);
  }

  Future<bool> removeString(PreferenceStoreStringValueKey key) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.removeString [${key.name}]');
    return await _prefs.remove(key.name);
  }

  Future<T?> getObject<T>(
    PreferenceStoreObjectValueKey key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    final jsonStr = _prefs.getString(key.name);
    if (jsonStr == null) return null;
    return fromJson(jsonDecode(jsonStr));
  }

  Future<bool> setObject(
    PreferenceStoreObjectValueKey key,
    Encodable object,
  ) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.setObject [${key.name}]');
    return await _prefs.setString(key.name, jsonEncode(object.toJson()));
  }

  Future<bool> setRawObject(
    PreferenceStoreObjectValueKey key,
    Map object,
  ) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.setRawObject [${key.name}]');
    return await _prefs.setString(key.name, jsonEncode(object));
  }

  Future<bool> removeObject(PreferenceStoreObjectValueKey key) async {
    assert(_allKeys.contains(key.name), 'Invalid key: ${key.name}');

    Logger.d('PreferenceStore.removeObject [${key.name}]');
    return await _prefs.remove(key.name);
  }

  Future<void> removeAll() async {
    Logger.i('PreferenceStore.removeAll');
    List<Future<bool>> removeFutures = [];

    for (String key in _allKeys) {
      removeFutures.add(_prefs.remove(key));
    }

    await Future.wait(removeFutures);
  }
}
