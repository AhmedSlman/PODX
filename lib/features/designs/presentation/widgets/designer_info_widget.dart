import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

class DesignerInfoWidget extends StatelessWidget {
  final String? designerName;

  const DesignerInfoWidget({super.key, required this.designerName});

  @override
  Widget build(BuildContext context) {
    final displayName = designerName ?? 'Unknown Designer';
    final initial = displayName.substring(0, 1).toUpperCase();

    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.grey200,
          child: Text(
            initial,
            style: AppText.s14Bold.withColor(AppColors.primary),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              displayName,
              style: AppText.s14Bold.withColor(AppColors.textPrimary),
            ),
            Text(
              'Premium Designer', // Default badge text
              style: AppText.s12Medium.withColor(AppColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}
