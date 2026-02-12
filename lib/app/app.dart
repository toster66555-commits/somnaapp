import 'package:flutter/material.dart';

import '../models/app_user.dart';
import '../screens/auth/auth_screen.dart';
import '../screens/main/main_shell_screen.dart';
import '../services/auth_local_service.dart';
import 'theme.dart';

class SomnaApp extends StatelessWidget {
  const SomnaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Somna Secra',
      debugShowCheckedModeBanner: false,
      theme: buildSomnaTheme(),
      home: const AppEntryPoint(),
    );
  }
}

class AppEntryPoint extends StatefulWidget {
  const AppEntryPoint({super.key});

  @override
  State<AppEntryPoint> createState() => _AppEntryPointState();
}

class _AppEntryPointState extends State<AppEntryPoint> {
  final AuthLocalService _authService = AuthLocalService();

  bool _isLoading = true;
  bool _isLoggedIn = false;
  AppUser? _user;

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final bool isLoggedIn = await _authService.isLoggedIn();
    final AppUser? user = await _authService.getUser();

    if (!mounted) {
      return;
    }

    setState(() {
      _isLoggedIn = isLoggedIn && user != null;
      _user = user;
      _isLoading = false;
    });
  }

  void _onAuthorized(AppUser user) {
    setState(() {
      _isLoggedIn = true;
      _user = user;
    });
  }

  Future<void> _onLogout() async {
    await _authService.logout();
    if (!mounted) {
      return;
    }
    setState(() {
      _isLoggedIn = false;
      _user = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (!_isLoggedIn || _user == null) {
      return AuthScreen(authService: _authService, onAuthorized: _onAuthorized);
    }

    return MainShellScreen(user: _user!, onLogout: _onLogout);
  }
}
