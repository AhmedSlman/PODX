import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ==========================================================================
//  APP TYPOGRAPHY - Premium Stark Geometry (Uber-like)
//  Uses Inter (EN) and Cairo (AR) with high-contrast weights.
// ==========================================================================

class AppText {
  AppText._();

  static String? get fontFamily => GoogleFonts.cairo().fontFamily;
  static String? get fallbackFont => GoogleFonts.inter().fontFamily;

  // ==================== BASE SIZES ====================

  static TextStyle _base(double size, double lineHeight) => GoogleFonts.cairo(
    fontSize: size,
    fontWeight: FontWeight.w400,
    height: lineHeight / size,
    letterSpacing: -0.3, // Slight negative tracking for sleek modern look
  );

  // ==================== PRESET SIZES ====================
  static TextStyle get s10 => _base(10, 14);
  static TextStyle get s10Medium => _base(10, 14).medium;
  static TextStyle get s10Bold => _base(10, 14).bold;

  static TextStyle get s12 => _base(12, 18);
  static TextStyle get s12Medium => _base(12, 18).medium;
  static TextStyle get s12SemiBold => _base(12, 18).semiBold;
  static TextStyle get s12Bold => _base(12, 18).bold;

  static TextStyle get s13 => _base(13, 18);
  static TextStyle get s13Medium => _base(13, 18).medium;
  static TextStyle get s13SemiBold => _base(13, 18).semiBold;
  static TextStyle get s13Bold => _base(13, 18).bold;

  static TextStyle get s14 => _base(14, 20);
  static TextStyle get s14Light => _base(14, 20).light;
  static TextStyle get s14Medium => _base(14, 20).medium;
  static TextStyle get s14SemiBold => _base(14, 20).semiBold;
  static TextStyle get s14Bold => _base(14, 20).bold;

  static TextStyle get s16 => _base(16, 24);
  static TextStyle get s16Medium => _base(16, 24).medium;
  static TextStyle get s16SemiBold => _base(16, 24).semiBold;
  static TextStyle get s16Bold => _base(16, 24).bold;
  static TextStyle get s16ExtraBold => _base(16, 24).extraBold;

  static TextStyle get s18 => _base(18, 26);
  static TextStyle get s18Medium => _base(18, 26).medium;
  static TextStyle get s18SemiBold => _base(18, 26).semiBold;
  static TextStyle get s18Bold => _base(18, 26).bold;

  // Headers are massive and bold
  static TextStyle get s20 => _base(20, 28);
  static TextStyle get s20SemiBold => _base(20, 28).semiBold;
  static TextStyle get s20Bold => _base(20, 28).bold;
  static TextStyle get s20ExtraBold => _base(20, 28).extraBold;

  static TextStyle get s24 => _base(24, 32);
  static TextStyle get s24SemiBold => _base(24, 32).semiBold;
  static TextStyle get s24Bold => _base(24, 32).bold;
  static TextStyle get s24ExtraBold => _base(24, 32).extraBold;

  static TextStyle get s28 => _base(28, 36);
  static TextStyle get s28Bold => _base(28, 36).bold;
  static TextStyle get s28ExtraBold => _base(28, 36).extraBold;

  static TextStyle get s32 => _base(32, 40);
  static TextStyle get s32Bold => _base(32, 40).bold;
  static TextStyle get s32ExtraBold => _base(32, 40).extraBold;

  // ==================== SEMANTIC NAMES ====================

  static TextStyle get display => s32Bold;
  static TextStyle get screenTitle => s28Bold;
  static TextStyle get sectionTitle => s20Bold;

  static TextStyle get body => s14;
  static TextStyle get bodyLarge => s16;
  static TextStyle get bodySmall => s12;

  static TextStyle get label => s12;
  static TextStyle get caption => s12;

  static TextStyle get buttonPrimary => s16Bold; // High impact
  static TextStyle get buttonSecondary => s16SemiBold;
}

// ==========================================================================
//  BACKWARD COMPATIBILITY
// ==========================================================================

typedef AppStyles = AppText;
typedef AppTextSizes = AppText;
typedef AppSemanticStyles = AppText;
typedef AppFonts = AppText;

// ==========================================================================
//  EXTENSIONS
// ==========================================================================

extension TextStyleX on TextStyle {
  TextStyle get light => copyWith(fontWeight: FontWeight.w300);
  TextStyle get regular => copyWith(fontWeight: FontWeight.w400);
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);
  TextStyle get extraBold => copyWith(fontWeight: FontWeight.w800);

  TextStyle withColor(Color color) => copyWith(color: color);
  TextStyle withSize(double size) => copyWith(fontSize: size);
  TextStyle withHeight(double h) => copyWith(height: h);

  TextStyle get english => GoogleFonts.inter(textStyle: this);
  TextStyle get arabic => GoogleFonts.cairo(textStyle: this);
}
