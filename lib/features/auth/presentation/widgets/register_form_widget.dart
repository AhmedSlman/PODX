import 'package:flutter/material.dart';
import 'package:podx_flutter/core/common/widgets/podx_text_field.dart';
import 'package:podx_flutter/core/common/widgets/podx_button.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

class RegisterFormWidget extends StatelessWidget {
  final String nameLabel;
  final String nameHint;
  final String emailLabel;
  final String emailHint;
  final String passwordLabel;
  final String passwordHint;
  final String registerButtonText;
  final String googleButtonText;
  final String alreadyHaveAccountText;
  final String loginText;
  final VoidCallback onRegisterPressed;
  final VoidCallback onGooglePressed;
  final VoidCallback onLoginPressed;

  const RegisterFormWidget({
    super.key,
    required this.nameLabel,
    required this.nameHint,
    required this.emailLabel,
    required this.emailHint,
    required this.passwordLabel,
    required this.passwordHint,
    required this.registerButtonText,
    required this.googleButtonText,
    required this.alreadyHaveAccountText,
    required this.loginText,
    required this.onRegisterPressed,
    required this.onGooglePressed,
    required this.onLoginPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PodXTextField(
          label: nameLabel,
          hint: nameHint,
          keyboardType: TextInputType.name,
          prefixIcon: const Icon(
            Icons.person_outline,
            color: AppColors.textHint,
          ),
        ),
        const SizedBox(height: 16),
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
        const SizedBox(height: 32),
        PodXButton(text: registerButtonText, onPressed: onRegisterPressed),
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
              alreadyHaveAccountText,
              style: AppText.s14Medium.withColor(AppColors.textSecondary),
            ),
            TextButton(
              onPressed: onLoginPressed,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: Size.zero,
              ),
              child: Text(
                loginText,
                style: AppText.s14Bold.withColor(AppColors.primary),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
