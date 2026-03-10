import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

class HomeHeaderWidget extends StatelessWidget {
  final String welcomeText;
  final String brandText;
  final VoidCallback onNotificationTap;

  const HomeHeaderWidget({
    super.key,
    required this.welcomeText,
    required this.brandText,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              welcomeText,
              style: AppText.s14Medium.withColor(AppColors.textSecondary),
            ),
            const SizedBox(height: 4),
            Text(
              brandText,
              style: AppText.s24Bold.withColor(AppColors.textPrimary),
            ),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.grey200),
          ),
          child: IconButton(
            onPressed: onNotificationTap,
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
