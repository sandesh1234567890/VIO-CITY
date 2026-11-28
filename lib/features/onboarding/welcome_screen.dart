import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/theme/vio_design_system.dart';
import 'package:vio_city_clone/core/widgets/vio_artwork.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return VioAmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 22, 24, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VioEntrance(child: Row(children: [const VioBrandLogo(size: 52, showGlow: false), const SizedBox(width: 8), const Text('VIO CITY', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 17, fontWeight: FontWeight.w800, letterSpacing: 0.5))])),
                const SizedBox(height: 26),
                VioEntrance(delay: const Duration(milliseconds: 80), child: const VioEyebrow(text: 'PREMIUM RIDES • MAHARASHTRA')),
                const SizedBox(height: 14),
                VioEntrance(
                  delay: const Duration(milliseconds: 130),
                  child: const Text(
                    'Your city.\nYour ride.',
                    style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 38, height: 1.08, fontWeight: FontWeight.w800, letterSpacing: -1.4),
                  ),
                ),
                const SizedBox(height: 12),
                VioEntrance(
                  delay: const Duration(milliseconds: 180),
                  child: const Text(
                    'Book cabs, autos and bikes with live tracking, OTP safety and captains you can trust.',
                    style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14, height: 1.5),
                  ),
                ),
                const SizedBox(height: 24),
                VioEntrance(delay: const Duration(milliseconds: 230), offsetY: 26, child: const VioCityArtwork(height: 208)),
                const SizedBox(height: 18),
                VioEntrance(
                  delay: const Duration(milliseconds: 280),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      _FeaturePill(icon: Icons.gps_fixed_rounded, label: 'Live tracking'),
                      _FeaturePill(icon: Icons.verified_user_outlined, label: 'OTP safe rides'),
                      _FeaturePill(icon: Icons.schedule_rounded, label: '24×7 service'),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                VioEntrance(delay: const Duration(milliseconds: 320), child: VioPrimaryButton(label: 'Continue as Rider', icon: Icons.arrow_forward_rounded, onPressed: () => context.go('/user/login'))),
                const SizedBox(height: 12),
                VioEntrance(delay: const Duration(milliseconds: 360), child: VioSecondaryButton(label: 'Continue as Captain', icon: Icons.local_taxi_rounded, onPressed: () => context.go('/captain/login'))),
                const SizedBox(height: 16),
                VioEntrance(
                  delay: const Duration(milliseconds: 400),
                  child: Center(
                    child: TextButton.icon(
                      onPressed: () => context.push('/learn'),
                      icon: const Icon(Icons.school_outlined, size: 17, color: VIOColors.vioOrange),
                      label: const Text('Learn the VIO way', style: TextStyle(color: VIOColors.vioOrange, fontWeight: FontWeight.w600, fontSize: 13)),
                    ),
                  ),
                ),
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('New here? ', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 13)),
                      TextButton(onPressed: () => context.go('/user/signup'), child: const Text('Sign up', style: TextStyle(color: VIOColors.vioRed, fontWeight: FontWeight.w700, fontSize: 13))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeaturePill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: VIOColors.vioSurfaceElevated.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: VIOColors.vioSurfaceDivider),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: VIOColors.vioOrange),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: VIOColors.vioTextSecondary, fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
