import 'package:shared_preferences/shared_preferences.dart';

class CacheHealper {
  static late SharedPreferences sharedPreference;

  static init() async {
    sharedPreference = await SharedPreferences.getInstance();
  }

  static bool? getBool(
    String key,
  ) {
    return sharedPreference.getBool(key);
  }

  static Future<bool> putBool({required String key, required bool data}) async {
    return sharedPreference.setBool(key, data);
  }

  static Future<bool> putData(
      {required String key, required dynamic data}) async {
    if (data is bool) return sharedPreference.setBool(key, data);
    if (data is int) return sharedPreference.setInt(key, data);
    if (data is String) return sharedPreference.setString(key, data);

    return sharedPreference.setDouble(key, data);
  }

  static dynamic getData(
    String key,
  ) {
    return sharedPreference.get(key);
  }

  static void removeData({
    required String key,
  }) {
    sharedPreference.remove(key);
  }
}
