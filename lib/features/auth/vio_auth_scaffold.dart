import 'package:flutter/material.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/theme/vio_design_system.dart';

class VioAuthScaffold extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;
  final Widget footer;
  final VoidCallback onBack;

  const VioAuthScaffold({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
    required this.footer,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return VioAmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: onBack,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: VIOColors.vioSurfaceElevated,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: VIOColors.vioSurfaceDivider),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new_rounded, color: VIOColors.vioTextPrimary, size: 18),
                      ),
                    ),
                    const Spacer(),
                    const VioBrandLogo(size: 38, showGlow: false),
                    const SizedBox(width: 8),
                    const Text('VIO CITY', style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 15, fontWeight: FontWeight.w800, letterSpacing: 0.4)),
                  ],
                ),
                const SizedBox(height: 30),
                VioEntrance(child: VioEyebrow(text: eyebrow)),
                const SizedBox(height: 14),
                VioEntrance(
                  delay: const Duration(milliseconds: 70),
                  child: Text(title, style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.6)),
                ),
                const SizedBox(height: 8),
                VioEntrance(
                  delay: const Duration(milliseconds: 120),
                  child: Text(subtitle, style: const TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14, height: 1.45)),
                ),
                const SizedBox(height: 28),
                VioEntrance(delay: const Duration(milliseconds: 170), offsetY: 24, child: child),
                const SizedBox(height: 22),
                VioEntrance(delay: const Duration(milliseconds: 220), child: footer),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
