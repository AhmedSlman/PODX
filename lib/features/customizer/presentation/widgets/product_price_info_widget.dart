import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

class ProductPriceInfoWidget extends StatelessWidget {
  final String title;
  final String description;
  final String price;

  const ProductPriceInfoWidget({
    super.key,
    required this.title,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppText.s20Bold.withColor(AppColors.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: AppText.s12Medium.withColor(AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(price, style: AppText.s24Bold.withColor(AppColors.primary)),
        ],
      ),
    );
  }
}
