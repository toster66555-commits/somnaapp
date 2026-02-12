import 'package:flutter/material.dart';

import '../../models/app_user.dart';
import '../../widgets/somna_header.dart';
import '../admin/admin_screen.dart';
import '../cart/cart_screen.dart';
import '../favorites/favorites_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({
    super.key,
    required this.user,
    required this.onLogout,
  });

  final AppUser user;
  final VoidCallback onLogout;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      const HomeScreen(),
      const FavoritesScreen(),
      const CartScreen(),
      ProfileScreen(user: widget.user, onLogout: widget.onLogout),
      if (widget.user.isAdmin) const AdminScreen(),
    ];

    final List<NavigationDestination> destinations = <NavigationDestination>[
      const NavigationDestination(
        icon: Icon(Icons.home_outlined),
        label: 'Главная',
      ),
      const NavigationDestination(
        icon: Icon(Icons.favorite_border),
        label: 'Избранное',
      ),
      const NavigationDestination(
        icon: Icon(Icons.shopping_bag_outlined),
        label: 'Корзина',
      ),
      const NavigationDestination(
        icon: Icon(Icons.person_outline),
        label: 'Профиль',
      ),
      if (widget.user.isAdmin)
        const NavigationDestination(
          icon: Icon(Icons.admin_panel_settings_outlined),
          label: 'Админ',
        ),
    ];

    return Scaffold(
      appBar: const SomnaHeader(),
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: destinations,
      ),
    );
  }
}
