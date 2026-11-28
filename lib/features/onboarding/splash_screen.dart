import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Simple delay - no backend calls, no network
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        try {
          context.go('/welcome');
        } catch (_) {}
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VIOColors.vioBlack,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: VIOColors.vioOrange,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.directions_car, color: VIOColors.black, size: 50),
            ),
            const SizedBox(height: 24),
            const Text('VIO CITY', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 28, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text('Vacation India Online', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14)),
            const SizedBox(height: 40),
            const CircularProgressIndicator(color: VIOColors.vioRed, strokeWidth: 3),
          ],
        ),
      ),
    );
  }
}
