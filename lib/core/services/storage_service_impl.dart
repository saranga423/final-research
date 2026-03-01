import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

class StorageServiceImpl implements StorageService {
  final FlutterSecureStorage _secureStorage;
  SharedPreferences? _prefs;

  StorageServiceImpl(this._secureStorage);

  Future<SharedPreferences> get _preferences async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  @override
  Future<void> write(String key, dynamic value, {bool secure = false}) async {
    final encodedValue = _encode(value);
    if (secure) {
      await _secureStorage.write(key: key, value: encodedValue);
    } else {
      final prefs = await _preferences;
      await prefs.setString(key, encodedValue);
    }
  }

  @override
  Future<dynamic> read(String key, {bool secure = false}) async {
    String? value;
    if (secure) {
      value = await _secureStorage.read(key: key);
    } else {
      final prefs = await _preferences;
      value = prefs.getString(key);
    }
    return value != null ? _decode(value) : null;
  }

  @override
  Future<void> delete(String key, {bool secure = false}) async {
    if (secure) {
      await _secureStorage.delete(key: key);
    } else {
      final prefs = await _preferences;
      await prefs.remove(key);
    }
  }

  @override
  Future<void> clearAll() async {
    final prefs = await _preferences;
    await prefs.clear();
    await _secureStorage.deleteAll();
  }

  @override
  Future<bool> containsKey(String key, {bool secure = false}) async {
    if (secure) {
      final value = await _secureStorage.read(key: key);
      return value != null;
    } else {
      final prefs = await _preferences;
      return prefs.containsKey(key);
    }
  }

  String _encode(dynamic value) {
    if (value is String) return value;
    return jsonEncode(value);
  }

  dynamic _decode(String value) {
    try {
      return jsonDecode(value);
    } catch (_) {
      return value;
    }
  }
}
