import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/design_search_bar_widget.dart';

class DesignLibraryLayoutWidget extends StatelessWidget {
  final String title;
  final String searchHint;
  final VoidCallback onClose;
  final ValueChanged<String> onSearchChanged;
  final Widget categoriesSection;
  final Widget gridSection;

  const DesignLibraryLayoutWidget({
    super.key,
    required this.title,
    required this.searchHint,
    required this.onClose,
    required this.onSearchChanged,
    required this.categoriesSection,
    required this.gridSection,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          // Drag Handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.grey200,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppText.s20Bold.withColor(AppColors.textPrimary),
                ),
                IconButton(
                  onPressed: onClose,
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: DesignSearchBarWidget(
              hintText: searchHint,
              onChanged: onSearchChanged,
            ),
          ),
          const SizedBox(height: 24),

          // Categories (Section Injection)
          categoriesSection,
          const SizedBox(height: 8),

          // Grid (Section Injection)
          Expanded(child: SingleChildScrollView(child: gridSection)),
        ],
      ),
    );
  }
}
