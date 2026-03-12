import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

class DesignSearchBarWidget extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const DesignSearchBarWidget({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.grey200.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: context.l10n.homeSearchHint,
                hintStyle: AppText.s14.withColor(AppColors.textHint),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: AppText.s14.withColor(AppColors.textPrimary),
            ),
          ),
          const Icon(Icons.search_rounded, color: AppColors.textHint, size: 22),
        ],
      ),
    );
  }
}
