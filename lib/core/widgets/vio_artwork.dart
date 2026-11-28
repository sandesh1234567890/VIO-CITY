import 'package:flutter/material.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';

/// Fresh, code-drawn hero artwork — no external image download needed.
class VioCityArtwork extends StatefulWidget {
  final double height;

  const VioCityArtwork({super.key, this.height = 220});

  @override
  State<VioCityArtwork> createState() => _VioCityArtworkState();
}

class _VioCityArtworkState extends State<VioCityArtwork> with SingleTickerProviderStateMixin {
  late final AnimationController _float = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: widget.height,
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF1A0F0C), VIOColors.vioBlack],
                  ),
                ),
              ),
            ),
            Positioned.fill(child: CustomPaint(painter: _CityPainter())),
            AnimatedBuilder(
              animation: _float,
              builder: (context, _) {
                final lift = Curves.easeInOut.transform(_float.value) * 5;
                return Positioned(
                  bottom: 28 + lift,
                  left: 26,
                  child: _FloatingCar(scale: 0.9 + (_float.value * 0.02)),
                );
              },
            ),
            const Positioned(top: 18, right: 18, child: _RouteBadge()),
            Positioned(
              left: 18,
              top: 18,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
                ),
                child: const Text('LIVE IN YOUR CITY', style: TextStyle(color: VIOColors.vioYellowLight, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1.1)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CityPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Horizon glow.
    final glow = Paint()
      ..shader = RadialGradient(
        center: Alignment(0.15, 0.85),
        radius: 0.75,
        colors: [VIOColors.vioOrange.withValues(alpha: 0.22), Colors.transparent],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Offset.zero & size, glow);

    // Skyline blocks.
    final heights = <double>[0.42, 0.58, 0.36, 0.66, 0.48, 0.72, 0.40, 0.55, 0.34];
    final bw = w / heights.length;
    for (var i = 0; i < heights.length; i++) {
      final bh = h * heights[i];
      final rect = RRect.fromRectAndRadius(Rect.fromLTWH(i * bw - 2, h - bh - 34, bw + 4, bh), const Radius.circular(6));
      canvas.drawRRect(
        rect,
        Paint()..color = Color.lerp(const Color(0xFF171313), const Color(0xFF241A17), i / heights.length)!,
      );

      // Warm windows.
      final cols = 3;
      final rows = (bh / 22).floor();
      for (var r = 0; r < rows; r++) {
        for (var c = 0; c < cols; c++) {
          if ((i + r + c) % 3 == 0) continue;
          final x = i * bw + 8 + c * (bw - 16) / cols;
          final y = h - bh - 26 + r * 22;
          canvas.drawRRect(
            RRect.fromRectAndRadius(Rect.fromLTWH(x, y, 4, 7), const Radius.circular(1.5)),
            Paint()..color = VIOColors.vioYellow.withValues(alpha: 0.18 + ((i + c) % 3) * 0.08),
          );
        }
      }
    }

    // Road perspective.
    final road = Path()
      ..moveTo(w * 0.30, h)
      ..lineTo(w * 0.44, h * 0.62)
      ..lineTo(w * 0.62, h * 0.62)
      ..lineTo(w * 0.92, h)
      ..close();
    canvas.drawPath(road, Paint()..color = const Color(0xFF0B0A0A));

    // Center route line.
    final linePaint = Paint()
      ..color = VIOColors.vioOrange.withValues(alpha: 0.55)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 4; i++) {
      final t = i / 4;
      final y1 = h * (0.66 + t * 0.34);
      final y2 = y1 + 14 + t * 16;
      final x1 = w * (0.52 + t * 0.03);
      final x2 = w * (0.53 + t * 0.06);
      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FloatingCar extends StatelessWidget {
  final double scale;

  const _FloatingCar({required this.scale});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: SizedBox(
        width: 156,
        height: 66,
        child: Stack(
          children: [
            Positioned(
              left: 10,
              bottom: 6,
              child: Container(
                width: 136,
                height: 34,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(colors: [Color(0xFF2A2220), Color(0xFF0F0D0D)]),
                  boxShadow: [BoxShadow(color: VIOColors.vioRed.withValues(alpha: 0.38), blurRadius: 26, offset: const Offset(0, 8))],
                ),
              ),
            ),
            Positioned(
              left: 42,
              top: 10,
              child: Container(
                width: 74,
                height: 26,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                  gradient: LinearGradient(colors: [VIOColors.vioOrange.withValues(alpha: 0.75), VIOColors.vioRed.withValues(alpha: 0.55)]),
                ),
              ),
            ),
            for (final x in <double>[26, 116])
              Positioned(
                left: x,
                bottom: 0,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: const Color(0xFF050505),
                    shape: BoxShape.circle,
                    border: Border.all(color: VIOColors.vioSurfaceLight, width: 3),
                  ),
                ),
              ),
            Positioned(
              right: 8,
              bottom: 16,
              child: Container(width: 8, height: 8, decoration: BoxDecoration(color: VIOColors.vioYellowLight, shape: BoxShape.circle, boxShadow: [BoxShadow(color: VIOColors.vioYellow, blurRadius: 12)])),
            ),
          ],
        ),
      ),
    );
  }
}

class _RouteBadge extends StatelessWidget {
  const _RouteBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: VIOColors.vioRed.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.local_taxi_rounded, color: VIOColors.vioOrange, size: 17),
          const SizedBox(width: 7),
          const Text('2 min away', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class VioLessonArtwork extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final double size;

  const VioLessonArtwork({super.key, required this.icon, required this.accent, this.size = 64});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [accent.withValues(alpha: 0.30), accent.withValues(alpha: 0.06)],
        ),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -14,
            bottom: -14,
            child: Container(width: 48, height: 48, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: accent.withValues(alpha: 0.22), width: 8))),
          ),
          Center(child: Icon(icon, color: accent, size: size * 0.42)),
        ],
      ),
    );
  }
}
