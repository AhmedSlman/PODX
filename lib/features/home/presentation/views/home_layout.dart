import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/common/widgets/podx_bottom_navigation_bar.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';

class HomeLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const HomeLayout({super.key, required this.navigationShell});

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true, // This allows the FAB to float "above" the content
      body: SafeArea(
        bottom: false, // Let content scroll behind the bar
        child: navigationShell,
      ),
      bottomNavigationBar: PodXBottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onFabTap: () => context.push('/customizer'),
        onTap: _goBranch,
      ),
    );
  }
}
