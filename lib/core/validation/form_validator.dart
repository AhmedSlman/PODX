import 'package:flutter/material.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

class FormValidator {
  static String? validateName(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.validationFieldRequired;
    }
    return null;
  }

  static String? validatePhone(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.validationPhoneRequired;
    }
    if (value.length < 8) {
      return context.l10n.validationPhoneShort;
    }
    return null;
  }

  static String? validateEmail(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.validationEmailRequired;
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return context.l10n.validationEmailInvalid;
    }
    return null;
  }

  static String? validateRequired(dynamic value, String errorMessage) {
    if (value == null || (value is String && value.trim().isEmpty)) {
      return errorMessage;
    }
    return null;
  }

  static String? validatePassword(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return context.l10n.validationPasswordRequired;
    }
    if (value.length < 6) {
      return context.l10n.validationPasswordShort;
    }
    return null;
  }

  static String? validateConfirmPassword(
    BuildContext context,
    String? value,
    String? password,
  ) {
    if (value == null || value.isEmpty) {
      return context.l10n.validationFieldRequired;
    }
    if (value != password) {
      return context.l10n.validationPasswordMismatch;
    }
    return null;
  }
}
