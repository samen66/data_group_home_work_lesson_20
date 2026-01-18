import 'package:flutter/material.dart';

/// Professional neutral color palette following Material Design 3 and WCAG AA standards
/// High contrast design for accessibility and professional appearance
class AppColors {
  AppColors._();

  // Base Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color nearBlack = Color(0xFF1A1A1A);

  // Neutral Grays (Material Design scale)
  static const Color gray50 = Color(0xFFFAFAFA);
  static const Color gray100 = Color(0xFFF5F5F5);
  static const Color gray200 = Color(0xFFEEEEEE);
  static const Color gray300 = Color(0xFFE0E0E0);
  static const Color gray400 = Color(0xFFBDBDBD);
  static const Color gray500 = Color(0xFF9E9E9E);
  static const Color gray600 = Color(0xFF757575);
  static const Color gray700 = Color(0xFF616161);
  static const Color gray800 = Color(0xFF424242);
  static const Color gray900 = Color(0xFF212121);

  // Primary Colors (Neutral - for semantic consistency)
  // Using grays as primary since we want neutral design
  static const Color primary = gray900; // Near black for primary elements
  static const Color primaryLight = gray700;
  static const Color primaryDark = black;

  // Secondary Colors (Neutral grays)
  static const Color secondary = gray700;
  static const Color secondaryLight = gray500;
  static const Color secondaryDark = gray900;

  // Background Colors
  static const Color background = white; // Pure white
  static const Color surface = white;
  static const Color surfaceVariant = gray50; // Subtle differentiation

  // Text Colors (High contrast for accessibility)
  static const Color textPrimary = gray900; // #212121 - 15.8:1 contrast on white
  static const Color textSecondary = gray700; // #616161 - 7.0:1 contrast on white
  static const Color textLight = gray500; // #9E9E9E - for captions
  static const Color textOnPrimary = white; // White text on dark backgrounds
  static const Color textOnAccent = white; // White text on accent color

  // Accent Color (Used sparingly for CTAs and highlights)
  static const Color accent = Color(0xFF1976D2); // Material Blue 700
  static const Color accentLight = Color(0xFF42A5F5); // Blue 400
  static const Color accentDark = Color(0xFF1565C0); // Blue 800

  // Functional Colors (Keep existing for consistency)
  static const Color success = Color(0xFF4CAF50); // Green 500
  static const Color warning = Color(0xFFFFA726); // Orange 400
  static const Color error = Color(0xFFE53935); // Red 600
  static const Color info = Color(0xFF42A5F5); // Blue 400

  // Neutral Colors (Borders, dividers, shadows)
  static const Color divider = gray300; // #E0E0E0
  static const Color border = gray200; // #EEEEEE
  static const Color shadow = Color(0x1A000000); // Subtle black with opacity
  static const Color shadowLight = Color(0x0D000000); // Lighter shadow
  static const Color shadowDark = Color(0x33000000); // Darker shadow
}
