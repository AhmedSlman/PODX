import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

class ColorPickerWidget extends StatelessWidget {
  final String selectedColorId;
  final ValueChanged<String> onColorChanged;

  const ColorPickerWidget({
    super.key,
    required this.selectedColorId,
    required this.onColorChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = [
      {
        'id': 'white',
        'name': context.l10n.customizerPureWhite,
        'value': Colors.white,
      },
      {
        'id': 'black',
        'name': context.l10n.customizerDeepBlack,
        'value': Colors.black,
      },
      {
        'id': 'grey',
        'name': context.l10n.customizerHeatherGrey,
        'value': Colors.grey,
      },
      {
        'id': 'navy',
        'name': context.l10n.customizerMidnightNavy,
        'value': const Color(0xFF000080),
      },
    ];

    final selectedColorName =
        colors.firstWhere((c) => c['id'] == selectedColorId)['name'] as String;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.l10n.customizerProductColor,
              style: AppText.s14SemiBold.withColor(AppColors.textPrimary),
            ),
            Text(
              selectedColorName,
              style: AppText.s12Medium.withColor(AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: colors.map((color) {
            final isSelected = selectedColorId == color['id'];
            final colorValue = color['value'] as Color;
            return GestureDetector(
              onTap: () => onColorChanged(color['id'] as String),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    width: 2,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.2),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: colorValue,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorValue == Colors.white
                          ? AppColors.grey200
                          : Colors.white24,
                      width: 1,
                    ),
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          size: 18,
                          color: colorValue == Colors.white
                              ? AppColors.primary
                              : Colors.white,
                        )
                      : null,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
