import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:vio_city_clone/core/theme/vio_design_system.dart';
import 'package:vio_city_clone/features/auth/vio_auth_scaffold.dart';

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
    return VioAuthScaffold(
      eyebrow: 'JOIN VIO CITY',
      title: 'Create your account.',
      subtitle: 'Ride smarter across Maharashtra with VIO CITY.',
      onBack: () => context.go('/welcome'),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            VioTextField(controller: _name, label: 'Full name', hint: 'Your name', icon: Icons.person_outline_rounded, validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter name' : null),
            const SizedBox(height: 14),
            VioTextField(controller: _email, label: 'Email address', hint: 'you@example.com', icon: Icons.alternate_email_rounded, keyboardType: TextInputType.emailAddress, validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter email' : null),
            const SizedBox(height: 14),
            VioTextField(controller: _phone, label: 'Phone number', hint: '10-digit mobile', icon: Icons.phone_outlined, keyboardType: TextInputType.phone, validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter phone' : null),
            const SizedBox(height: 14),
            VioTextField(controller: _pass, label: 'Password', hint: 'Create a password', icon: Icons.lock_outline_rounded, obscure: true, inputAction: TextInputAction.done, validator: (v) => (v == null || v.isEmpty) ? 'Enter password' : null),
            const SizedBox(height: 26),
            VioPrimaryButton(label: 'Create account', icon: Icons.arrow_forward_rounded, loading: _loading, onPressed: _signup),
          ],
        ),
      ),
      footer: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Already have an account? ', style: TextStyle(color: VIOColorsText.secondary, fontSize: 13)),
            TextButton(onPressed: () => context.go('/user/login'), child: const Text('Sign in', style: TextStyle(color: VIOColorsText.accent, fontWeight: FontWeight.w700))),
          ],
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
