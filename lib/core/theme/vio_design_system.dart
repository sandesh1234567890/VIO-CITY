import 'package:flutter/material.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';

/// ============================================================================
/// VIO CITY — Professional Design System
/// Premium dark surfaces, brand-red/orange/yellow accents, reusable motion.
/// ============================================================================

class VioBrandLogo extends StatelessWidget {
  final double size;
  final bool showGlow;

  const VioBrandLogo({super.key, this.size = 96, this.showGlow = true});

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      'assets/logo/vio_logo_final.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Icon(Icons.directions_car_rounded, size: size * 0.55, color: VIOColors.vioOrange),
    );

    if (!showGlow) return logo;

    return Container(
      width: size * 1.4,
      height: size * 1.4,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            VIOColors.vioRed.withValues(alpha: 0.18),
            VIOColors.vioOrange.withValues(alpha: 0.07),
            Colors.transparent,
          ],
          stops: const [0.0, 0.55, 1.0],
        ),
      ),
      child: Center(child: logo),
    );
  }
}

class VioAmbientBackground extends StatelessWidget {
  final Widget child;

  const VioAmbientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [VIOColors.vioBlack, Color(0xFF120A08), VIOColors.vioBlack],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
        ),
        Positioned(
          top: -140,
          right: -90,
          child: _GlowOrb(size: 340, color: VIOColors.vioRed, opacity: 0.13),
        ),
        Positioned(
          bottom: -180,
          left: -110,
          child: _GlowOrb(size: 420, color: VIOColors.vioOrange, opacity: 0.10),
        ),
        child,
      ],
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final double size;
  final Color color;
  final double opacity;

  const _GlowOrb({required this.size, required this.color, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withValues(alpha: opacity), Colors.transparent],
          stops: const [0.0, 1.0],
        ),
      ),
    );
  }
}

/// Fade + slide entrance with an optional stagger delay.
class VioEntrance extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final double offsetY;

  const VioEntrance({super.key, required this.child, this.delay = Duration.zero, this.offsetY = 18});

  @override
  State<VioEntrance> createState() => _VioEntranceState();
}

class _VioEntranceState extends State<VioEntrance> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 620));
  late final Animation<double> _fade = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  late final Animation<Offset> _slide = Tween<Offset>(begin: Offset(0, widget.offsetY / 100), end: Offset.zero)
      .animate(CurvedAnimation(parent: _c, curve: Curves.easeOutCubic));

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.delay, () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

class VioGlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? borderColor;
  final VoidCallback? onTap;

  const VioGlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 20,
    this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            VIOColors.vioSurfaceElevated.withValues(alpha: 0.96),
            VIOColors.vioSurface.withValues(alpha: 0.88),
          ],
        ),
        border: Border.all(color: borderColor ?? VIOColors.vioSurfaceDivider, width: 1),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.35), blurRadius: 24, offset: const Offset(0, 10)),
        ],
      ),
      child: child,
    );

    if (onTap == null) return card;
    return Material(color: Colors.transparent, child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(radius), child: card));
  }
}

class VioPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  final IconData? icon;

  const VioPrimaryButton({super.key, required this.label, this.onPressed, this.loading = false, this.icon});

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: enabled
                ? [VIOColors.vioRed, VIOColors.vioOrangeDark]
                : [VIOColors.vioSurfaceLight, VIOColors.vioSurfaceLight],
          ),
          boxShadow: enabled
              ? [BoxShadow(color: VIOColors.vioRed.withValues(alpha: 0.30), blurRadius: 22, offset: const Offset(0, 8))]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(16),
            child: Center(
              child: loading
                  ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white))
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (icon != null) ...[Icon(icon, color: Colors.white, size: 20), const SizedBox(width: 10)],
                        Text(label, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.3)),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class VioSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  const VioSecondaryButton({super.key, required this.label, this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: VIOColors.vioTextPrimary,
          side: BorderSide(color: VIOColors.vioSurfaceDivider, width: 1.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 19, color: VIOColors.vioOrange), const SizedBox(width: 9)],
            Text(label),
          ],
        ),
      ),
    );
  }
}

class VioTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final String? Function(String?)? validator;
  final bool obscure;
  final TextInputType keyboardType;
  final TextInputAction inputAction;

  const VioTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.validator,
    this.obscure = false,
    this.keyboardType = TextInputType.text,
    this.inputAction = TextInputAction.next,
  });

  @override
  State<VioTextField> createState() => _VioTextFieldState();
}

class _VioTextFieldState extends State<VioTextField> {
  late bool _obscure = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscure,
      keyboardType: widget.keyboardType,
      textInputAction: widget.inputAction,
      validator: widget.validator,
      style: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 15),
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        prefixIcon: Icon(widget.icon, color: VIOColors.vioOrange, size: 20),
        suffixIcon: widget.obscure
            ? IconButton(
                icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: VIOColors.vioTextMuted, size: 19),
                onPressed: () => setState(() => _obscure = !_obscure),
              )
            : null,
      ),
    );
  }
}

class VioEyebrow extends StatelessWidget {
  final String text;

  const VioEyebrow({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: VIOColors.vioRed.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: VIOColors.vioRed.withValues(alpha: 0.30)),
      ),
      child: Text(text, style: const TextStyle(color: VIOColors.vioOrange, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
    );
  }
}

class VioBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const VioBottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final items = <Map<String, dynamic>>[
      {'icon': Icons.home_rounded, 'label': 'Home'},
      {'icon': Icons.school_outlined, 'label': 'Learn'},
      {'icon': Icons.history_toggle_off, 'label': 'Trips'},
      {'icon': Icons.notifications_none_rounded, 'label': 'Alerts'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: VIOColors.vioSurface.withValues(alpha: 0.96),
        border: Border(top: BorderSide(color: VIOColors.vioSurfaceDivider)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _NavItem(
                    icon: items[i]['icon'] as IconData,
                    label: items[i]['label'] as String,
                    active: currentIndex == i,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Short aliases used by the redesigned auth screens.
class VIOColorsText {
  static const Color secondary = VIOColors.vioTextSecondary;
  static const Color accent = VIOColors.vioOrange;
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({required this.icon, required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = active ? VIOColors.vioOrange : VIOColors.vioTextMuted;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: active ? 24 : 22),
            const SizedBox(height: 5),
            Text(label, style: TextStyle(color: color, fontSize: 10.5, fontWeight: active ? FontWeight.w700 : FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
