import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ProfileOptionsContainerWidget extends StatelessWidget {
  final Widget child;

  const ProfileOptionsContainerWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.borderLight, width: 1),
      ),
      child: child,
    );
  }
}
