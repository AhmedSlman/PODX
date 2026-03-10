import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';

class CustomizerBottomPanelWidget extends StatelessWidget {
  final List<Widget> children;

  const CustomizerBottomPanelWidget({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [const SizedBox(height: 20), ...children],
      ),
    );
  }
}
