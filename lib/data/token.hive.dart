import 'package:hive/hive.dart';

class AuthLocalService {
  static final Box _box = Hive.box('authBox');

  // Save login data
  static Future<void> saveLoginData({
    required String token,
    required String userType,
    required String userJson,
  }) async {
    await _box.put('token', token);
    await _box.put('userType', userType);
    await _box.put('userJson', userJson);
  }

  // Getters
  static String? getToken() => _box.get('token');
  static String? getUserType() => _box.get('userType');
  static String? getUserJson() => _box.get('userJson');

  // Clear (logout)
  static Future<void> clearLoginData() async {
    await _box.clear();
  }
}
