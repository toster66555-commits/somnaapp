import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../models/app_user.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.user, required this.onLogout});

  final AppUser user;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          'Профиль',
          style: theme.textTheme.headlineSmall?.copyWith(
            color: brandBlue,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: brandGray),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _profileRow('Имя', user.fullName),
                const SizedBox(height: 12),
                _profileRow('Email', user.email),
                const SizedBox(height: 12),
                _profileRow('Телефон', user.phone),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: onLogout,
          style: FilledButton.styleFrom(backgroundColor: brandBlue),
          icon: const Icon(Icons.logout),
          label: const Text('Выйти'),
        ),
      ],
    );
  }

  Widget _profileRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w600, color: brandBlue),
        ),
        const SizedBox(height: 4),
        Text(value),
      ],
    );
  }
}
