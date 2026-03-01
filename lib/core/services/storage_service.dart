import 'dart:async';

abstract class StorageService {
  Future<void> write(String key, dynamic value, {bool secure = false});
  Future<dynamic> read(String key, {bool secure = false});
  Future<void> delete(String key, {bool secure = false});
  Future<void> clearAll();
  Future<bool> containsKey(String key, {bool secure = false});
}
