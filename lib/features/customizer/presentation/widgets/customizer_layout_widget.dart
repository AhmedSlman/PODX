import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

class CustomizerLayoutWidget extends StatelessWidget {
  final String title;
  final String doneLabel;
  final VoidCallback onBack;
  final VoidCallback onDone;
  final Widget previewSection;
  final Widget controlSection;

  const CustomizerLayoutWidget({
    super.key,
    required this.title,
    required this.doneLabel,
    required this.onBack,
    required this.onDone,
    required this.previewSection,
    required this.controlSection,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
          ),
          onPressed: onBack,
        ),
        title: Text(
          title,
          style: AppText.s18Bold.withColor(AppColors.textPrimary),
        ),
        actions: [
          TextButton(
            onPressed: onDone,
            child: Text(
              doneLabel,
              style: AppText.s14Bold.withColor(AppColors.primary),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Interactive Preview
            Expanded(flex: 3, child: previewSection),

            // 2. Control Panel Section
            controlSection,
          ],
        ),
      ),
    );
  }
}
