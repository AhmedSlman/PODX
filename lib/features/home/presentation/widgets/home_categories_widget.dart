import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';
import 'package:podx_flutter/core/common/widgets/section_header.dart';

class HomeCategoriesWidget extends StatelessWidget {
  final List<HomeItemModel> categories;
  final String title;
  final String actionText;
  final VoidCallback? onActionTap;

  const HomeCategoriesWidget({
    super.key,
    required this.categories,
    required this.title,
    required this.actionText,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    // Static colors for now
    final List<Color> bgColors = [
      const Color(0xFFFFEFEF),
      const Color(0xFFEFFFFB),
      const Color(0xFFF4EFFF),
      const Color(0xFFFFF7EF),
      const Color(0xFFEFF9FF),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          actionText: actionText,
          onActionTap: onActionTap,
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            clipBehavior: Clip.none,
            itemBuilder: (context, index) {
              final cat = categories[index];
              final bgColor = bgColors[index % bgColors.length];
              return Container(
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: bgColor.withValues(alpha: 0.5),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          cat.subtitle ?? '📦',
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cat.title,
                      style: AppText.s12SemiBold.withColor(
                        AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
