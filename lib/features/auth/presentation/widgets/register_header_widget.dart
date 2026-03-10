import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';

class RegisterHeaderWidget extends StatelessWidget {
  final String logoText;
  final String title;
  final String subtitle;

  const RegisterHeaderWidget({
    super.key,
    required this.logoText,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Text(
          logoText,
          style: AppText.s32ExtraBold.withColor(AppColors.textPrimary),
        ),
        const SizedBox(height: 64),
        Text(
          title,
          style: AppText.s32ExtraBold.withColor(AppColors.textPrimary),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: AppText.s16Medium.withColor(AppColors.textSecondary),
        ),
      ],
    );
  }
}
