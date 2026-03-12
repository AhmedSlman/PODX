import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'designer_info_widget.dart';
import 'design_badge_widget.dart';
import 'design_tag_widget.dart';

class DesignInfoBodyWidget extends StatelessWidget {
  final String title;
  final double? price;
  final String? description;
  final List<String>? tags;
  final String? categoryName;
  final String? designerName;

  const DesignInfoBodyWidget({
    super.key,
    required this.title,
    this.price,
    this.description,
    this.tags,
    this.categoryName,
    this.designerName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (categoryName != null) DesignBadgeWidget(label: categoryName!),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppText.s28Bold.withColor(AppColors.textPrimary),
                ),
              ),
              const SizedBox(width: 16),
              Text(
                '${price?.toStringAsFixed(2) ?? '0.00'} ج.م', // Price formatting matching app style
                style: AppText.s24Bold.withColor(AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          DesignerInfoWidget(designerName: designerName),
          const SizedBox(height: 32),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 32),
          Text(
            l10n.designAbout,
            style: AppText.s18Bold.withColor(AppColors.textPrimary),
          ),
          const SizedBox(height: 12),
          Text(
            description ?? '',
            style: AppText.s14
                .withColor(AppColors.textSecondary)
                .copyWith(height: 1.6),
          ),
          const SizedBox(height: 32),
          if (tags != null && tags!.isNotEmpty) ...[
            Text(
              l10n.designTags,
              style: AppText.s16Bold.withColor(AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 10,
              children: tags!.map((tag) => DesignTagWidget(tag: tag)).toList(),
            ),
          ],
        ],
      ),
    );
  }
}
