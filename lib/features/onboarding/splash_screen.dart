import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/theme/vio_design_system.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..forward();
  late final Animation<double> _scale = Tween<double>(begin: 0.72, end: 1.0).animate(CurvedAnimation(parent: _c, curve: Curves.easeOutBack));
  late final Animation<double> _fade = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _c, curve: Curves.easeOut));

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        try {
          context.go('/welcome');
        } catch (_) {}
      }
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VioAmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _c,
                builder: (context, _) => FadeTransition(
                  opacity: _fade,
                  child: Transform.scale(scale: _scale.value, child: const VioBrandLogo(size: 132)),
                ),
              ),
              const SizedBox(height: 26),
              FadeTransition(
                opacity: _fade,
                child: const Text(
                  'VIO CITY',
                  style: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: 2.4),
                ),
              ),
              const SizedBox(height: 8),
              FadeTransition(
                opacity: _fade,
                child: const Text('Vacation India Online', style: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 13, letterSpacing: 0.8)),
              ),
              const SizedBox(height: 52),
              SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(color: VIOColors.vioRed, strokeWidth: 3, backgroundColor: VIOColors.vioSurfaceDivider),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
