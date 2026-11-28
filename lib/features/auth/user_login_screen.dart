import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';

class UserLoginScreen extends StatefulWidget {
  const UserLoginScreen({super.key});

  @override
  State<UserLoginScreen> createState() => _UserLoginScreenState();
}

class _UserLoginScreenState extends State<UserLoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VIOColors.vioBlack,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Container(width: 60, height: 60, decoration: BoxDecoration(color: VIOColors.vioOrange, shape: BoxShape.circle), child: const Icon(Icons.directions_car, color: VIOColors.black, size: 32)),
                const SizedBox(height: 20),
                const Text('Welcome Back', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 28, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text('Sign in to your VIO CITY account', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14)),
                const SizedBox(height: 32),
                TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email', hintText: 'Enter your email'), validator: (v) => v!.isEmpty ? 'Enter email' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _pass, decoration: const InputDecoration(labelText: 'Password', hintText: 'Enter your password'), obscureText: true, validator: (v) => v!.isEmpty ? 'Enter password' : null),
                const SizedBox(height: 24),
                SizedBox(width: double.infinity, height: 56, child: ElevatedButton(onPressed: _loading ? null : _login, child: _loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: VIOColors.black)) : const Text('Login'))),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: _loading ? null : () {
                      _email.text = 'renderlive@example.com';
                      _pass.text = '123456';
                      _login();
                    },
                    child: const Text('Demo Login'),
                  ),
                ),
                const SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('New user? ', style: TextStyle(color: VIOColors.vioTextSecondary)), TextButton(onPressed: () => context.go('/user/signup'), child: const Text('Sign Up', style: TextStyle(color: VIOColors.vioRed, fontWeight: FontWeight.w600)))]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final dio = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
      final res = await dio.post('/users/login', data: {'email': _email.text, 'password': _pass.text});
      if (mounted) {
        final token = res.data['token'] ?? '';
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('userType', 'user');
        await prefs.setString('token', token);
        await prefs.setString('userId', res.data['user']['_id'] ?? '');
        context.go('/home');
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}
