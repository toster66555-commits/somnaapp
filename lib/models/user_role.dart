enum UserRole {
  user,
  admin;

  String get displayName {
    switch (this) {
      case UserRole.user:
        return 'Пользователь';
      case UserRole.admin:
        return 'Администратор';
    }
  }
}
