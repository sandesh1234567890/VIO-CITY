import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import 'package:vio_city_clone/core/theme/vio_design_system.dart';
import 'package:vio_city_clone/features/auth/vio_auth_scaffold.dart';

class CaptainSignupScreen extends StatefulWidget {
  const CaptainSignupScreen({super.key});

  @override
  State<CaptainSignupScreen> createState() => _CaptainSignupScreenState();
}

class _CaptainSignupScreenState extends State<CaptainSignupScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _plate = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return VioAuthScaffold(
      eyebrow: 'JOIN AS CAPTAIN',
      title: 'Drive with VIO.',
      subtitle: 'Register your vehicle and start earning on your schedule.',
      onBack: () => context.go('/welcome'),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            VioTextField(controller: _name, label: 'Full name', hint: 'Your name', icon: Icons.person_outline_rounded, validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter name' : null),
            const SizedBox(height: 14),
            VioTextField(controller: _email, label: 'Email address', hint: 'captain@example.com', icon: Icons.alternate_email_rounded, keyboardType: TextInputType.emailAddress, validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter email' : null),
            const SizedBox(height: 14),
            VioTextField(controller: _phone, label: 'Phone number', hint: '10-digit mobile', icon: Icons.phone_outlined, keyboardType: TextInputType.phone, validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter phone' : null),
            const SizedBox(height: 14),
            VioTextField(controller: _plate, label: 'Vehicle plate', hint: 'MH01AB1234', icon: Icons.confirmation_number_outlined, validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter plate number' : null),
            const SizedBox(height: 14),
            VioTextField(controller: _pass, label: 'Password', hint: 'Create a password', icon: Icons.lock_outline_rounded, obscure: true, inputAction: TextInputAction.done, validator: (v) => (v == null || v.isEmpty) ? 'Enter password' : null),
            const SizedBox(height: 26),
            VioPrimaryButton(label: 'Register as captain', icon: Icons.arrow_forward_rounded, loading: _loading, onPressed: _signup),
          ],
        ),
      ),
      footer: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Already registered? ', style: TextStyle(color: VIOColorsText.secondary, fontSize: 13)),
            TextButton(onPressed: () => context.go('/captain/login'), child: const Text('Sign in', style: TextStyle(color: VIOColorsText.accent, fontWeight: FontWeight.w700))),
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
      await dio.post('/captain/register', data: {'email': _email.text, 'password': _pass.text, 'fullname': {'firstname': _name.text, 'lastname': ''}, 'vehicle': {'color': 'Black', 'plate': _plate.text, 'capacity': 4, 'vehicleType': 'car'}});
      if (mounted) context.go('/captain/login');
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Signup failed: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}
