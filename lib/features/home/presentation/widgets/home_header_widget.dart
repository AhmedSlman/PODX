import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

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
    return Column(
      // Changed from Row to Column to accommodate the new search bar below the header texts
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          // Original header row for welcome/brand text and notification icon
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
        ),
        const SizedBox(height: 20), // Spacing between header and search bar
        GestureDetector(
          onTap: () {
            // TODO: Navigate to search screen
          },
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(
                0xFFF9F9F9,
              ), // Light background like the design
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.grey200.withValues(
                  alpha: 0.5,
                ), // Very light border
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.homeSearchHint,
                    style: AppText.s14.withColor(AppColors.textHint),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(
                  Icons.search_rounded,
                  color: AppColors.textHint,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
