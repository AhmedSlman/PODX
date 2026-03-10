import 'package:flutter/material.dart';
import 'package:podx_flutter/core/common/widgets/podx_text_field.dart';
import 'package:podx_flutter/core/common/widgets/podx_button.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

class LoginFormWidget extends StatelessWidget {
  final String emailLabel;
  final String emailHint;
  final String passwordLabel;
  final String passwordHint;
  final String forgotPasswordText;
  final String loginButtonText;
  final String googleButtonText;
  final String dontHaveAccountText;
  final String registerText;
  final VoidCallback onLoginPressed;
  final VoidCallback onGooglePressed;
  final VoidCallback onForgotPasswordPressed;
  final VoidCallback onRegisterPressed;

  const LoginFormWidget({
    super.key,
    required this.emailLabel,
    required this.emailHint,
    required this.passwordLabel,
    required this.passwordHint,
    required this.forgotPasswordText,
    required this.loginButtonText,
    required this.googleButtonText,
    required this.dontHaveAccountText,
    required this.registerText,
    required this.onLoginPressed,
    required this.onGooglePressed,
    required this.onForgotPasswordPressed,
    required this.onRegisterPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PodXTextField(
          label: emailLabel,
          hint: emailHint,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: const Icon(
            Icons.email_outlined,
            color: AppColors.textHint,
          ),
        ),
        const SizedBox(height: 16),
        PodXTextField(
          label: passwordLabel,
          hint: passwordHint,
          obscureText: true,
          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.textHint),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: onForgotPasswordPressed,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              minimumSize: Size.zero,
            ),
            child: Text(
              forgotPasswordText,
              style: AppText.s14Medium.withColor(AppColors.primary),
            ),
          ),
        ),
        const SizedBox(height: 24),
        PodXButton(text: loginButtonText, onPressed: onLoginPressed),
        const SizedBox(height: 16),
        PodXButton(
          text: googleButtonText,
          type: PodXButtonType.outline,
          icon: Icons.g_mobiledata,
          onPressed: onGooglePressed,
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              dontHaveAccountText,
              style: AppText.s14Medium.withColor(AppColors.textSecondary),
            ),
            TextButton(
              onPressed: onRegisterPressed,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: Size.zero,
              ),
              child: Text(
                registerText,
                style: AppText.s14Bold.withColor(AppColors.primary),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
