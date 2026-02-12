import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_user.dart';
import '../models/user_role.dart';

class AuthLocalService {
  static const String _userNameKey = 'user_name';
  static const String _userEmailKey = 'user_email';
  static const String _userPhoneKey = 'user_phone';
  static const String _userPasswordKey = 'user_password';
  static const String _userRoleKey = 'user_role';
  static const String _isLoggedInKey = 'is_logged_in';

  // Регистрируем пользователя локально.
  // Важно: пароль хранится в открытом виде только для учебного примера.
  Future<void> register({
    required AppUser user,
    required String password,
  }) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, user.fullName);
    await prefs.setString(_userEmailKey, user.email.toLowerCase().trim());
    await prefs.setString(_userPhoneKey, user.phone.trim());
    await prefs.setString(_userPasswordKey, password);
    await prefs.setString(_userRoleKey, user.role.name);
    await prefs.setBool(_isLoggedInKey, true);
  }

  Future<bool> login({required String email, required String password}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String savedEmail = prefs.getString(_userEmailKey) ?? '';
    final String savedPassword = prefs.getString(_userPasswordKey) ?? '';

    final bool matches =
        savedEmail == email.toLowerCase().trim() && savedPassword == password;
    if (matches) {
      await prefs.setBool(_isLoggedInKey, true);
    }
    return matches;
  }

  Future<void> logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, false);
  }

  Future<bool> isLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<AppUser?> getUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? fullName = prefs.getString(_userNameKey);
    final String? email = prefs.getString(_userEmailKey);
    final String? phone = prefs.getString(_userPhoneKey);
    final String? roleStr = prefs.getString(_userRoleKey);

    if (fullName == null || email == null || phone == null) {
      return null;
    }

    return AppUser.fromMap(<String, String>{
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': roleStr ?? UserRole.user.name,
    });
  }
}
