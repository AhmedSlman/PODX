import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import '../../data/model/design_model.dart';
import '../sections/design_details_section.dart';

class DesignDetailsView extends StatelessWidget {
  final DesignModel design;

  const DesignDetailsView({super.key, required this.design});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Main Content Section (Now includes the button inside scroll)
          SingleChildScrollView(child: DesignDetailsSection(design: design)),

          // Floating Back Button
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: InkWell(
                onTap: () => context.pop(),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
