import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../models/app_user.dart';
import '../../models/user_role.dart';
import '../../services/auth_local_service.dart';
import '../../widgets/auth_text_field.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    required this.authService,
    required this.onAuthorized,
  });

  final AuthLocalService authService;
  final ValueChanged<AppUser> onAuthorized;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  final GlobalKey<FormState> _loginFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _registerFormKey = GlobalKey<FormState>();

  final TextEditingController _loginEmailController = TextEditingController();
  final TextEditingController _loginPasswordController =
      TextEditingController();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  UserRole _selectedRole = UserRole.user;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 12),
              const Text(
                'SOMNA SECRA',
                style: TextStyle(
                  color: brandBlue,
                  fontSize: 30,
                  letterSpacing: 6,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              TabBar(
                controller: _tabController,
                labelColor: brandBlue,
                indicatorColor: brandBlue,
                tabs: const <Tab>[
                  Tab(text: 'Вход'),
                  Tab(text: 'Регистрация'),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: <Widget>[_buildLoginForm(), _buildRegisterForm()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Form(
      key: _loginFormKey,
      child: ListView(
        children: <Widget>[
          AuthTextField(
            controller: _loginEmailController,
            label: 'Email',
            keyboardType: TextInputType.emailAddress,
            validator: _validateEmail,
          ),
          const SizedBox(height: 12),
          AuthTextField(
            controller: _loginPasswordController,
            label: 'Пароль',
            obscureText: true,
            validator: _validatePassword,
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _isLoading ? null : _onLoginPressed,
            style: FilledButton.styleFrom(backgroundColor: brandBlue),
            child: _isLoading
                ? const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Войти'),
          ),
        ],
      ),
    );
  }

  Widget _buildRegisterForm() {
    return Form(
      key: _registerFormKey,
      child: ListView(
        children: <Widget>[
          AuthTextField(
            controller: _nameController,
            label: 'Имя и фамилия',
            validator: (String? value) {
              if (value == null || value.trim().isEmpty) {
                return 'Введите имя';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          AuthTextField(
            controller: _emailController,
            label: 'Email',
            keyboardType: TextInputType.emailAddress,
            validator: _validateEmail,
          ),
          const SizedBox(height: 12),
          AuthTextField(
            controller: _phoneController,
            label: 'Телефон',
            keyboardType: TextInputType.phone,
            validator: (String? value) {
              if (value == null || value.trim().isEmpty) {
                return 'Введите телефон';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          AuthTextField(
            controller: _passwordController,
            label: 'Пароль',
            obscureText: true,
            validator: _validatePassword,
          ),
          const SizedBox(height: 16),
          const Text(
            'Выберите роль:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          SegmentedButton<UserRole>(
            segments: const [
              ButtonSegment(
                value: UserRole.user,
                label: Text('Пользователь'),
                icon: Icon(Icons.person),
              ),
              ButtonSegment(
                value: UserRole.admin,
                label: Text('Администратор'),
                icon: Icon(Icons.admin_panel_settings),
              ),
            ],
            selected: {_selectedRole},
            onSelectionChanged: (Set<UserRole> newSelection) {
              setState(() {
                _selectedRole = newSelection.first;
              });
            },
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _isLoading ? null : _onRegisterPressed,
            style: FilledButton.styleFrom(backgroundColor: brandBlue),
            child: _isLoading
                ? const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Зарегистрироваться'),
          ),
        ],
      ),
    );
  }

  Future<void> _onLoginPressed() async {
    if (!_loginFormKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final bool success = await widget.authService.login(
      email: _loginEmailController.text,
      password: _loginPasswordController.text,
    );
    final AppUser? user = await widget.authService.getUser();

    if (!mounted) {
      return;
    }

    setState(() {
      _isLoading = false;
    });

    if (!success || user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Неверный email или пароль')),
      );
      return;
    }

    widget.onAuthorized(user);
  }

  Future<void> _onRegisterPressed() async {
    if (!_registerFormKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final AppUser user = AppUser(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      role: _selectedRole,
    );

    await widget.authService.register(
      user: user,
      password: _passwordController.text,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isLoading = false;
    });

    widget.onAuthorized(user);
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Введите email';
    }
    if (!value.contains('@')) {
      return 'Некорректный email';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Введите пароль';
    }
    if (value.length < 6) {
      return 'Минимум 6 символов';
    }
    return null;
  }
}
