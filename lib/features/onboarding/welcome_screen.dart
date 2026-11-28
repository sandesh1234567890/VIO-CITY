import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VIOColors.vioBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: VIOColors.vioOrange,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.directions_car, color: VIOColors.black, size: 40),
              ),
              const SizedBox(height: 24),
              const Text('VIO CITY', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 28, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text('Vacation India Online', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14)),
              const SizedBox(height: 40),
              const Text('Ride with confidence.', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              const Text('Book cabs, autos, bikes and premium rides across Maharashtra.', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14, height: 1.5), textAlign: TextAlign.center),
              const SizedBox(height: 40),
              SizedBox(width: double.infinity, height: 56, child: ElevatedButton(onPressed: () => context.go('/user/login'), child: const Text('Rider Login'))),
              const SizedBox(height: 12),
              SizedBox(width: double.infinity, height: 56, child: OutlinedButton(onPressed: () => context.go('/captain/login'), child: const Text('Captain Login'))),
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('New to VIO CITY? ', style: TextStyle(color: VIOColors.vioTextSecondary)), TextButton(onPressed: () => context.go('/user/signup'), child: const Text('Sign Up', style: TextStyle(color: VIOColors.vioRed, fontWeight: FontWeight.w600)))]),
            ],
          ),
        ),
      ),
    );
  }
}
