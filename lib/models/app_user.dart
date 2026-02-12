import 'user_role.dart';

class AppUser {
  const AppUser({
    required this.fullName,
    required this.email,
    required this.phone,
    this.role = UserRole.user,
  });

  final String fullName;
  final String email;
  final String phone;
  final UserRole role;

  bool get isAdmin => role == UserRole.admin;

  // Преобразуем объект в Map для сохранения в локальное хранилище.
  Map<String, String> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.name,
    };
  }

  // Восстанавливаем объект из Map после чтения из хранилища.
  factory AppUser.fromMap(Map<String, String> map) {
    return AppUser(
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: UserRole.values.firstWhere(
        (r) => r.name == map['role'],
        orElse: () => UserRole.user,
      ),
    );
  }
}
