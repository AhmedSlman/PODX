import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';

enum PodXButtonType { primary, secondary, outline, text }

class PodXButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final PodXButtonType type;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;

  const PodXButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = PodXButtonType.primary,
    this.isLoading = false,
    this.isFullWidth = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    Widget buttonChild = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(
                _getLoadingColor(context),
              ),
            ),
          ),
          const SizedBox(width: 12),
        ] else if (icon != null) ...[
          Icon(icon, size: 20),
          const SizedBox(width: 8),
        ],
        Text(text),
      ],
    );

    Widget button;
    switch (type) {
      case PodXButtonType.primary:
      case PodXButtonType
          .secondary: // Both use standard ElevatedButton but rely on Theme overrides
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: type == PodXButtonType.secondary
              ? ElevatedButton.styleFrom(
                  backgroundColor: AppColors.grey800,
                  foregroundColor: AppColors.white,
                )
              : null, // Default uses primary
          child: buttonChild,
        );
        break;
      case PodXButtonType.outline:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          child: buttonChild,
        );
        break;
      case PodXButtonType.text:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          child: buttonChild,
        );
        break;
    }

    return isFullWidth
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }

  Color _getLoadingColor(BuildContext context) {
    switch (type) {
      case PodXButtonType.primary:
      case PodXButtonType.secondary:
        return AppColors.white;
      case PodXButtonType.outline:
      case PodXButtonType.text:
        return AppColors.primary;
    }
  }
}
