import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

class HomeBannerCard extends StatelessWidget {
  final HomeItemModel banner;

  const HomeBannerCard({super.key, required this.banner});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(banner.imageUrl ?? ''),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.4),
            BlendMode.darken,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              banner.title,
              style: AppText.s20Bold.withColor(AppColors.white),
            ),
            const SizedBox(height: 8),
            if (banner.subtitle != null)
              Text(
                banner.subtitle!,
                style: AppText.s12Medium.withColor(
                  AppColors.white.withValues(alpha: 0.8),
                ),
              ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                context.l10n.shopNow,
                style: AppText.s12Bold.withColor(AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
