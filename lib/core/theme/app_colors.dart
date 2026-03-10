import 'package:flutter/material.dart';

// ==========================================================================
//  APP COLORS - Premium UI Monochromatic Palette (Uber-like)
// ==========================================================================

class AppColors {
  AppColors._();

  // ==================== BRAND (Stark Contrast) ====================
  // Uber uses pure black for primary actions and pure white backgrounds.
  static const Color primary = Color(0xFF000000); // Pure Black
  static const Color background = Color(
    0xFFF9F9FB,
  ); // Premium Off-White (Softer than pure white)

  // ==================== TEXT ====================
  static const Color textPrimary = Color(0xFF000000); // Pure Black Text
  static const Color textSecondary = Color(0xFF545454); // Deep Gray Text
  static const Color textHint = Color(0xFF9E9E9E); // Medium Hint
  static const Color textMuted = Color(0xFFC2C2C2); // Soft Gray

  // ==================== STATUS (Semantic) ====================
  static const Color success = Color(0xFF05A660); // Clean Green
  static const Color danger = Color(0xFFE53535); // Sharp Red
  static const Color errorColor = Color(0xFFE53E3E);
  static const Color warning = Color(0xFFE57A00);
  static const Color info = Color(0xFF0066FF);

  // ==================== SURFACES & BORDERS ====================
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;

  // Input fields use very light fills in premium apps like Uber/Apple
  static const Color inputFill = Color(0xFFF3F4F6); // Grey 100
  static const Color offWhite = Color(0xFFF9F9F9); // Nuanced surface

  static const Color overlay = Color(0x99000000); // 60% Black overlay

  // Ultra-subtle borders
  static const Color borderLight = Color(0xFFE5E7EB); // Grey 200
  static const Color divider = Color(0xFFF3F4F6); // Grey 100

  // ==================== GREY SCALE ====================
  static const Color grey100 = Color(0xFFF3F4F6); // Input fills
  static const Color grey200 = Color(0xFFE5E7EB); // Borders
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF); // Icons
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);

  // ==================== COLOR SCHEMES ====================

  static final ColorScheme lightScheme = ColorScheme.fromSeed(
    seedColor: primary,
    primary: primary,
    onPrimary: white,
    secondary: grey800,
    onSecondary: white,
    surface: background,
    onSurface: textPrimary,
    surfaceContainerHighest: grey100, // For dense backgrounds like cards/inputs
    onSurfaceVariant: textSecondary,
    outline: borderLight,
    error: errorColor,
    onError: white,
    brightness: Brightness.light,
  );

  static final ColorScheme darkScheme = ColorScheme.fromSeed(
    seedColor: white,
    primary: white, // In dark theme, primary buttons are white
    onPrimary: black,
    secondary: grey200,
    onSecondary: black,
    surface: black,
    onSurface: white,
    surfaceContainerHighest: grey900,
    onSurfaceVariant: grey400,
    outline: grey800,
    error: danger,
    onError: black,
    brightness: Brightness.dark,
  );

  // Legacy mappings to prevent breaks
  static const Color secondary = borderLight;
  static const Color border = borderLight;
  static const Color muted = textMuted;
  static const Color onPrimary = white;
  static const Color grey1 = grey100;
  static const Color onSurface = textPrimary;
}

// ==========================================================================
//  CONTEXT EXTENSION
// ==========================================================================

extension ColorSchemeContext on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  Color get primaryColor => colorScheme.primary;
  Color get onPrimaryColor => colorScheme.onPrimary;
  Color get surfaceColor => colorScheme.surface;
  Color get onSurfaceColor => colorScheme.onSurface;
  Color get errorColor => colorScheme.error;
  Color get borderColor => colorScheme.outline;
}
