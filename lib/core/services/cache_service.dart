import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheStorage {
  static SharedPreferences? _sharedPreferences;

  static SharedPreferences get _prefs {
    final prefs = _sharedPreferences;
    if (prefs == null) {
      throw StateError('CacheStorage.init() must be called before use.');
    }
    return prefs;
  }

  static Future<void> init([SharedPreferences? instance]) async {
    _sharedPreferences = instance ?? await SharedPreferences.getInstance();
  }

  static Future<void> write(String key, dynamic value) async {
    if (value is String) {
      await _prefs.setString(key, value);
    } else if (value is int) {
      await _prefs.setInt(key, value);
    } else if (value is double) {
      await _prefs.setDouble(key, value);
    } else if (value is bool) {
      await _prefs.setBool(key, value);
    } else if (value is List<String>) {
      await _prefs.setStringList(key, value);
    } else if (value is Map<String, dynamic>) {
      await _prefs.setString(key, jsonEncode(value));
    } else {
      throw ArgumentError.value(
        value,
        'value',
        'Unsupported CacheStorage type: ${value.runtimeType}',
      );
    }
  }

  static Map<String, dynamic>? _tryDecode(String key) {
    try {
      final decoded = jsonDecode(_prefs.getString(key) ?? '');
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return null;
    } on Object catch (_) {
      return null;
    }
  }

  static dynamic read(String key, {bool isDecoded = false}) {
    try {
      if (isDecoded) {
        return _tryDecode(key);
      }
      return _prefs.get(key);
    } on Object catch (_) {
      return null;
    }
  }

  static Future<void> delete(String key) async {
    try {
      await _prefs.remove(key);
    } on Object catch (_) {}
  }

  static Future<void> deleteAll() async {
    try {
      await _prefs.clear();
    } on Object catch (_) {}
  }
}

class SecureStorage {
  SecureStorage._();

  // resetOnError (on by default): a restored backup or rotated OEM key makes
  // every read throw; resetting the entry lets the user log in again instead
  // of bricking startup.
  static const _storage = FlutterSecureStorage();

  static Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  static Future<String?> read(String key) async => _storage.read(key: key);

  static Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }
}
