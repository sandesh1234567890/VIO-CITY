import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';

class UserSignupScreen extends StatefulWidget {
  const UserSignupScreen({super.key});

  @override
  State<UserSignupScreen> createState() => _UserSignupScreenState();
}

class _UserSignupScreenState extends State<UserSignupScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();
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
                const Text('Create Account', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 28, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text('Join VIO CITY today', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14)),
                const SizedBox(height: 32),
                TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Full Name'), validator: (v) => v!.isEmpty ? 'Enter name' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email'), validator: (v) => v!.isEmpty ? 'Enter email' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _phone, decoration: const InputDecoration(labelText: 'Phone Number'), validator: (v) => v!.isEmpty ? 'Enter phone' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _pass, decoration: const InputDecoration(labelText: 'Password'), obscureText: true, validator: (v) => v!.isEmpty ? 'Enter password' : null),
                const SizedBox(height: 24),
                SizedBox(width: double.infinity, height: 56, child: ElevatedButton(onPressed: _loading ? null : _signup, child: _loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: VIOColors.black)) : const Text('Create Account'))),
                const SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('Already have account? ', style: TextStyle(color: VIOColors.vioTextSecondary)), TextButton(onPressed: () => context.go('/user/login'), child: const Text('Login', style: TextStyle(color: VIOColors.vioRed, fontWeight: FontWeight.w600)))]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final dio = Dio(BaseOptions(baseUrl: 'https://uber-backend-6y2q.onrender.com'));
      await dio.post('/users/register', data: {'email': _email.text, 'password': _pass.text, 'fullname': {'firstname': _name.text, 'lastname': ''}});
      if (mounted) context.go('/user/login');
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Signup failed: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}
