import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../injection_container.dart';

class CacheHelper {
  static SharedPreferences? sharedPreferences;

  static init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static Future<bool> putBoolean({
    required String key,
    required bool value,
  }) async {
    return await sharedPreferences!.setBool(key, value);
  }

  static dynamic getData({required String key}) {
    return sharedPreferences?.get(key) ?? 'No data found!';
  }

  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    if (value is String) return await sharedPreferences!.setString(key, value);
    if (value is List<String>)
      return await sharedPreferences!.setStringList(key, value);
    if (value is int) return await sharedPreferences!.setInt(key, value);
    if (value is bool) return await sharedPreferences!.setBool(key, value);

    return await sharedPreferences!.setDouble(key, value);
  }

  static Future<bool> remove({required String key}) async {
    return await sharedPreferences!.remove(key);
  }

  static Future<bool> clearShared() async {
    return await sharedPreferences!.clear();
  }
}

////////////////////////////////////////////////////////////////////////////////

class SecureStorage {
  static const String languageCodeKey = "languageCode";
  static const String tokenKey = "token";
  static const String firstNameKey = "firstName";
  static const String lastNameKey = "lastName";
  static const String emailKey = "email";
  static const String cardIdKey = "cardId";
  static const String birthdayKey = "birthday";
  static FlutterSecureStorage? storage;

  static initStorage() {
    storage = FlutterSecureStorage(aOptions: _secureOption());
  }

  static AndroidOptions _secureOption() =>
      const AndroidOptions(encryptedSharedPreferences: true);

  static Future<void> writeSecureList({
    required String key,
    required List<dynamic> list,
  }) async {
    String encodedList = jsonEncode(list);
    await storage!.write(key: key, value: encodedList);
  }

  static Future<List<dynamic>> readSecureList({required String key}) async {
    String? encodedList = await storage!.read(key: key);
    if (encodedList != null) {
      return List<dynamic>.from(jsonDecode(encodedList));
    }
    return [];
  }

  static Future<bool> readSecureBoolean({required String key}) async {
    dynamic value = await storage?.read(key: key);
    return value == 'true';
  }

  static Future<void> writeSecureData({
    required String key,
    required dynamic value,
  }) async {
    await storage!.write(key: key, value: value.toString());
  }

  static dynamic readSecureData({required String key}) async {
    String value = await storage!.read(key: key) ?? 'No data found!';
    return value;
  }

  static Future<void> deleteSecureData({required String key}) async {
    await storage!.delete(key: key);
  }

  static Future<void> storeAllSecureData() async {}

  static Future<void> deleteAllSecureData() async {
    await deleteSecureData(key: tokenKey);
    await deleteSecureData(key: firstNameKey);
    await deleteSecureData(key: lastNameKey);
    await deleteSecureData(key: emailKey);
    await deleteSecureData(key: birthdayKey);
    token = null;
    firstName = null;
    lastName = null;
    email = null;
    birthday = null;
  }

  static Future<String> downloadPath() async {
    final dir = await getApplicationDocumentsDirectory();
    return dir.path;
  }
}
