import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ============================================================================
/// VIO CITY — Design System & Color Theory
/// Brand: VIO CITY (Vacation India Online)
/// Logo: Red VI monogram + Orange circle/plane/train + Yellow sun glow
/// UI: Deep dark background + vibrant red/orange/yellow accents
/// ============================================================================

class VIOColors {
  // ── Brand Primary ──
  static const Color vioRed = Color(0xFFE62B1E);      // VI monogram red
  static const Color vioRedDark = Color(0xFFB71C1C);  // darker red for pressed states
  static const Color vioOrange = Color(0xFFFFB300);   // circle border / accents
  static const Color vioOrangeDark = Color(0xFFF57C00);
  static const Color vioYellow = Color(0xFFFFCC00);   // sun glow / highlights
  static const Color vioYellowLight = Color(0xFFFFE082);

  // ── Brand Surface (Deep Dark) ──
  static const Color vioBlack = Color(0xFF0A0A0A); // deeper than pure black
  static const Color vioSurface = Color(0xFF121212);  // main panels
  static const Color vioSurfaceElevated = Color(0xFF1C1C1C); // cards
  static const Color vioSurfaceLight = Color(0xFF252525); // raised elements
  static const Color vioSurfaceDivider = Color(0xFF2A2A2A);

  // ── Text ──
  static const Color black = Color(0xFF0A0A0A);    // alias for backward compat
  static const Color white = Color(0xFFFFFFFF);    // alias for backward compat
  static const Color vioTextPrimary = Color(0xFFFFFFFF);
  static const Color vioTextSecondary = Color(0xFFB0B0B0);
  static const Color vioTextMuted = Color(0xFF757575);
  static const Color vioTextOnRed = Color(0xFFFFFFFF);
  static const Color vioTextOnOrange = Color(0xFF000000);

  // ── Semantic ──
  static const Color vioSuccess = Color(0xFF4CAF50);
  static const Color vioGreen = Color(0xFF4CAF50);
  static const Color vioBlue = Color(0xFF2196F3);
  static const Color vioWarning = Color(0xFFFFB300);
  static const Color vioError = Color(0xFFE62B1E);
  static const Color vioInfo = Color(0xFF2196F3);

  // ── Shadows ──
  static const Color vioShadow = Color(0x26000000);   // 15% black
  static const Color vioShadowSoft = Color(0x14000000); // 8% black
}

class VIOTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: VIOColors.vioBlack,
      colorScheme: const ColorScheme.dark(
        primary: VIOColors.vioRed,
        secondary: VIOColors.vioOrange,
        surface: VIOColors.vioSurface,
        background: VIOColors.vioBlack,
        error: VIOColors.vioRed,
        onPrimary: VIOColors.vioTextOnRed,
        onSecondary: VIOColors.vioTextOnOrange,
        onSurface: VIOColors.vioTextPrimary,
        onBackground: VIOColors.vioTextPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: VIOColors.vioBlack,
        foregroundColor: VIOColors.vioTextPrimary,
        elevation: 0,
        centerTitle: false,
        toolbarHeight: 56,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.5),
        displayMedium: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 28, fontWeight: FontWeight.w700),
        headlineLarge: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 24, fontWeight: FontWeight.w700),
        headlineMedium: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 20, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 18, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 16, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 16, fontWeight: FontWeight.w400),
        bodyMedium: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14, fontWeight: FontWeight.w400),
        labelLarge: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 14, fontWeight: FontWeight.w600),
        bodySmall: TextStyle(color: VIOColors.vioTextMuted, fontSize: 12, fontWeight: FontWeight.w400),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: VIOColors.vioSurfaceLight,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        hintStyle: const TextStyle(color: VIOColors.vioTextMuted, fontSize: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: VIOColors.vioSurfaceDivider)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: VIOColors.vioSurfaceDivider)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: VIOColors.vioRed, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: VIOColors.vioRed)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: VIOColors.vioRed,
          foregroundColor: VIOColors.vioTextOnRed,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.5),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: VIOColors.vioTextPrimary,
          side: const BorderSide(color: VIOColors.vioSurfaceDivider),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      cardTheme: CardThemeData(
        color: VIOColors.vioSurfaceElevated,
        elevation: 4,
        shadowColor: VIOColors.vioShadow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: const DividerThemeData(color: VIOColors.vioSurfaceDivider, thickness: 1),
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) => states.contains(MaterialState.selected) ? VIOColors.vioRed : VIOColors.vioTextMuted),
        trackColor: MaterialStateProperty.resolveWith((states) => states.contains(MaterialState.selected) ? VIOColors.vioRed.withOpacity(0.3) : VIOColors.vioSurfaceDivider),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: VIOColors.vioSurfaceLight,
        selectedColor: VIOColors.vioRed,
        labelStyle: const TextStyle(color: VIOColors.vioTextPrimary, fontSize: 13, fontWeight: FontWeight.w600),
        secondaryLabelStyle: const TextStyle(color: VIOColors.vioTextOnRed, fontSize: 13, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: VIOColors.vioSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24))),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: VIOColors.vioSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: TextStyle(color: VIOColors.vioTextPrimary, fontSize: 20, fontWeight: FontWeight.w700),
        contentTextStyle: TextStyle(color: VIOColors.vioTextSecondary, fontSize: 14),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: VIOColors.vioRed),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{TargetPlatform.android: FadeUpwardsPageTransitionsBuilder()},
      ),
    );
  }

  static ButtonStyle vioSolidButton({Color? bgColor, Color? textColor}) {
    return ElevatedButton.styleFrom(
      backgroundColor: bgColor ?? VIOColors.vioRed,
      foregroundColor: textColor ?? VIOColors.vioTextOnRed,
      elevation: 0,
      padding: const EdgeInsets.symmetric(vertical: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.5),
    );
  }

  static ButtonStyle vioOutlinedButton({Color? borderColor, Color? textColor}) {
    return OutlinedButton.styleFrom(
      foregroundColor: textColor ?? VIOColors.vioTextPrimary,
      side: BorderSide(color: borderColor ?? VIOColors.vioSurfaceDivider, width: 1.5),
      padding: const EdgeInsets.symmetric(vertical: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    );
  }

  static BoxDecoration vioCardDecoration({Color? color, double radius = 16}) {
    return BoxDecoration(
      color: color ?? VIOColors.vioSurfaceElevated,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [BoxShadow(color: VIOColors.vioShadowSoft, blurRadius: 12, offset: const Offset(0, 4))],
    );
  }
}

// ── Backward-compatible aliases ──
class AppColors {
  static const Color black = VIOColors.vioBlack;
  static const Color white = VIOColors.vioTextPrimary;
  static const Color background = VIOColors.vioBlack;
  static const Color surface = VIOColors.vioSurface;
  static const Color surfaceLight = VIOColors.vioSurfaceLight;
  static const Color textPrimary = VIOColors.vioTextPrimary;
  static const Color textSecondary = VIOColors.vioTextSecondary;
  static const Color accent = VIOColors.vioRed;
  static const Color green = VIOColors.vioSuccess;
  static const Color blue = VIOColors.vioInfo;
  static const Color red = VIOColors.vioRed;
  static const Color yellow = VIOColors.vioWarning;
  static const Color border = VIOColors.vioSurfaceDivider;
  static const Color inputBg = VIOColors.vioSurfaceLight;
}

class AppTheme {
  static ThemeData get darkTheme => VIOTheme.darkTheme;
  static ButtonStyle vioSolidButton({Color? bgColor, Color? textColor}) => VIOTheme.vioSolidButton(bgColor: bgColor, textColor: textColor);
  static ButtonStyle vioOutlinedButton({Color? borderColor, Color? textColor}) => VIOTheme.vioOutlinedButton(borderColor: borderColor, textColor: textColor);
  static BoxDecoration vioCardDecoration({Color? color, double radius = 16}) => VIOTheme.vioCardDecoration(color: color, radius: radius);
}
