import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/features/customizer/data/model/customizer_model.dart';

class ProductSideSwitcherWidget extends StatelessWidget {
  final ProductSide currentSide;
  final VoidCallback onToggle;

  const ProductSideSwitcherWidget({
    super.key,
    required this.currentSide,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SideButton(
            label: context.l10n.customizerFrontView,
            isSelected: currentSide == ProductSide.front,
            onTap: () {
              if (currentSide != ProductSide.front) onToggle();
            },
          ),
          _SideButton(
            label: context.l10n.customizerBackView,
            isSelected: currentSide == ProductSide.back,
            onTap: () {
              if (currentSide != ProductSide.back) onToggle();
            },
          ),
        ],
      ),
    );
  }
}

class _SideButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SideButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: AppText.s12Bold.withColor(
            isSelected ? AppColors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
