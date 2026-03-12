import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import '../sections/designs_header_section.dart';
import '../sections/designs_categories_section.dart';
import '../sections/designs_grid_section.dart';

class DesignsView extends StatelessWidget {
  const DesignsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: DesignsHeaderSection(),
            ),
            DesignsCategoriesSection(),
            SizedBox(height: 16),
            Expanded(child: DesignsGridSection()),
          ],
        ),
      ),
    );
  }
}
