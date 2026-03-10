import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';

class FullScreenButtonWidget extends StatelessWidget {
  final VoidCallback onTap;

  const FullScreenButtonWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.8),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: const Icon(
          Icons.fullscreen_rounded,
          color: AppColors.primary,
          size: 24,
        ),
      ),
    );
  }
}
