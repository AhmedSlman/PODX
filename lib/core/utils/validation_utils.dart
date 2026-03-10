import 'package:flutter/material.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

/// نظام التحقق من صحة البيانات والتعبيرات النمطية
/// Comprehensive Data Validation and Regex System
class ValidationUtils {
  ValidationUtils._();

  // ==================== REGULAR EXPRESSIONS ====================

  static final RegExp doubleNumRegEx = RegExp(r'(^\d*\.?\d*)');
  static final RegExp intNumRegEx = RegExp(r'(^\d*)');
  static final RegExp arabicRegEx = RegExp(r'[\u0600-\u06FF]');
  static final RegExp englishReg = RegExp(r"^[a-zA-Z]+$");
  static final RegExp emailReg = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  );
  static final RegExp phoneRegex = RegExp(
    r"^(?:\966)?(5|50|53|56|54|59|51|58|57)([0-9]{8})$",
  );

  // ==================== REGEX HELPERS ====================

  static bool isValidEmail(String email) => emailReg.hasMatch(email);
  static bool isValidSaudiPhone(String phone) => phoneRegex.hasMatch(phone);
  static bool containsArabic(String text) => arabicRegEx.hasMatch(text);
  static bool isEnglishOnly(String text) => englishReg.hasMatch(text);

  // ==================== FIELD VALIDATORS ====================

  /// التحقق من الحقل المطلوب
  static String? requiredField(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.validationFieldRequired;
    }
    return null;
  }

  /// التحقق من رقم الهاتف السعودي
  static String? phoneValidation(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.validationPhoneRequired;
    }
    if (!isValidSaudiPhone(value.trim())) {
      return context.l10n.validationPhoneShort;
    }
    return null;
  }

  /// التحقق من البريد الإلكتروني
  static String? emailValidation(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.validationEmailRequired;
    }
    if (!isValidEmail(value.trim())) {
      return context.l10n.validationEmailInvalid;
    }
    return null;
  }

  /// التحقق من كلمة المرور
  static String? passwordValidation(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.validationPasswordRequired;
    }
    if (value.trim().length < 8) {
      return context.l10n.validationPasswordShort;
    }
    return null;
  }

  /// التحقق من الحد الأدنى للطول
  static String? minLengthValidation(
    BuildContext context,
    String? value,
    int minLength,
  ) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.validationFieldRequired;
    }
    if (value.trim().length < minLength) {
      // Manual dynamic mapping placeholder, usually requires specific ARB parameters
      return "\${context.l10n.validationTooShort} \$minLength";
    }
    return null;
  }
}
