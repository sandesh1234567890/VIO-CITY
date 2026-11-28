import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vio_city_clone/core/theme/vio_design_system.dart';
import 'package:vio_city_clone/features/auth/vio_auth_scaffold.dart';

class CaptainLoginScreen extends StatefulWidget {
  const CaptainLoginScreen({super.key});

  @override
  State<CaptainLoginScreen> createState() => _CaptainLoginScreenState();
}

class _CaptainLoginScreenState extends State<CaptainLoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return VioAuthScaffold(
      eyebrow: 'CAPTAIN SIGN IN',
      title: 'Ready to drive?',
      subtitle: 'Sign in to go online and accept ride requests.',
      onBack: () => context.go('/welcome'),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            VioTextField(controller: _email, label: 'Email address', hint: 'captain@example.com', icon: Icons.alternate_email_rounded, keyboardType: TextInputType.emailAddress, validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter email' : null),
            const SizedBox(height: 16),
            VioTextField(controller: _pass, label: 'Password', hint: 'Enter your password', icon: Icons.lock_outline_rounded, obscure: true, inputAction: TextInputAction.done, validator: (v) => (v == null || v.isEmpty) ? 'Enter password' : null),
            const SizedBox(height: 26),
            VioPrimaryButton(label: 'Go online', icon: Icons.arrow_forward_rounded, loading: _loading, onPressed: _login),
            const SizedBox(height: 12),
            VioSecondaryButton(label: 'Try demo account', icon: Icons.bolt_rounded, onPressed: _loading ? null : _demoLogin),
          ],
        ),
      ),
      footer: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('New captain? ', style: TextStyle(color: VIOColorsText.secondary, fontSize: 13)),
            TextButton(onPressed: () => context.go('/captain/signup'), child: const Text('Register', style: TextStyle(color: VIOColorsText.accent, fontWeight: FontWeight.w700))),
          ],
        ),
      ),
    );
  }

  void _demoLogin() {
    _email.text = 'captain@test.com';
    _pass.text = '123456';
    _login();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final dio = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
      final res = await dio.post('/captain/login', data: {'email': _email.text, 'password': _pass.text});
      if (mounted) {
        final token = res.data['token'] ?? '';
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('userType', 'captain');
        await prefs.setString('token', token);
        await prefs.setString('userId', res.data['captain']['_id'] ?? '');
        context.go('/captain/home');
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}
