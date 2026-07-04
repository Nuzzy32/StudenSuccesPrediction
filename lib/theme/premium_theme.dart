import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PremiumTheme {
  // Theme styling guidelines: Ethereal Glass Vantablack/OLED Theme

  // Colors
  static const Color background = Color(0xFF030303); // OLED black
  static const Color surfaceOuter = Color(0xFF0C0C0F); // Double-bezel outer card bg
  static const Color surfaceInner = Color(0xFF08080A); // Double-bezel inner card bg
  static const Color cardBorder = Color(0xFF1F1F27); // Subtle card outline
  static const Color dividerColor = Color(0xFF14141A);
  
  // Accents
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryGlow = Color(0xFF4F46E5);
  static const Color accentPurple = Color(0xFF8B5CF6);
  static const Color accentCyan = Color(0xFF06B6D4);
  
  // Semantic Colors
  static const Color success = Color(0xFF10B981); // Emerald/Green for Graduate
  static const Color warning = Color(0xFFF59E0B); // Amber for Enrolled
  static const Color danger = Color(0xFFEF4444);  // Crimson/Red for Dropout
  
  // Text Colors
  static const Color textPrimary = Color(0xFFF3F4F6); // Warm off-white
  static const Color textSecondary = Color(0xFF9CA3AF); // Muted gray
  static const Color textMuted = Color(0xFF6B7280); // Darker gray for details

  // Spacing (Material 8dp Grid System)
  static const double space2 = 2.0;
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  static const double space40 = 40.0;
  static const double space48 = 48.0;
  static const double space64 = 64.0;

  // Custom Cubic Bezier curves for smooth animation
  static const Curve fluidCurve = Cubic(0.32, 0.72, 0.0, 1.0);
  static const Duration animationDurationFast = Duration(milliseconds: 150);
  static const Duration animationDurationNormal = Duration(milliseconds: 300);
  static const Duration animationDurationSlow = Duration(milliseconds: 700);

  // Typography Hierarchy
  static TextStyle get display => GoogleFonts.plusJakartaSans(
    fontSize: 32.0,
    fontWeight: FontWeight.w800,
    color: textPrimary,
    letterSpacing: -0.8,
  );

  static TextStyle get headingLarge => GoogleFonts.plusJakartaSans(
    fontSize: 24.0,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    letterSpacing: -0.5,
  );

  static TextStyle get headingMedium => GoogleFonts.plusJakartaSans(
    fontSize: 20.0,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    letterSpacing: -0.3,
  );

  static TextStyle get bodyLarge => GoogleFonts.plusJakartaSans(
    fontSize: 16.0,
    fontWeight: FontWeight.w500,
    color: textPrimary,
    height: 1.5,
  );

  static TextStyle get bodyMedium => GoogleFonts.plusJakartaSans(
    fontSize: 14.0,
    fontWeight: FontWeight.w500,
    color: textSecondary,
    height: 1.5,
  );

  static TextStyle get labelMicro => GoogleFonts.plusJakartaSans(
    fontSize: 10.0,
    fontWeight: FontWeight.w700,
    color: textMuted,
    letterSpacing: 1.5,
  );

  static TextStyle get buttonText => GoogleFonts.plusJakartaSans(
    fontSize: 15.0,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.2,
  );

  /// Standard dark ThemeData mapping
  static ThemeData get themeData {
    return ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: accentPurple,
        surface: surfaceOuter,
        error: danger,
      ),
      textTheme: TextTheme(
        displayLarge: display,
        headlineLarge: headingLarge,
        headlineMedium: headingMedium,
        bodyLarge: bodyLarge,
        bodyMedium: bodyMedium,
      ),
    );
  }
}
