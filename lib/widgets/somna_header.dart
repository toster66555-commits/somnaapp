import 'package:flutter/material.dart';

import '../app/theme.dart';

class SomnaHeader extends StatelessWidget implements PreferredSizeWidget {
  const SomnaHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        'SOMNA SECRA',
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w500,
          letterSpacing: 6,
          color: brandBlue,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: brandGray),
      ),
    );
  }
}
