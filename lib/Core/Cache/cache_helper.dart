import 'package:shared_preferences/shared_preferences.dart';

abstract class CacheHelper {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Object? getValue({required String key}) {
    return prefs.get(key);
  }

  static Future<bool> setValue({
    required String key,
    required dynamic value,
  }) async {
    if (value is bool) {
      return await prefs.setBool(key, value);
    } else if (value is int) {
      return await prefs.setInt(key, value);
    } else if (value is double) {
      return await prefs.setDouble(key, value);
    } else if (value is List<String>) {
      return await prefs.setStringList(key, value);
    } else {
      return await prefs.setString(key, value.toString());
    }
  }

  static Future<bool> removeData({required String key}) async {
    return await prefs.remove(key);
  }

  static Future<bool> clearData() async {
    return await prefs.clear();
  }
}