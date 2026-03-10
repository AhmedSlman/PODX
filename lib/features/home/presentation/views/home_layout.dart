import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/common/widgets/podx_bottom_navigation_bar.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';

class HomeLayout extends StatelessWidget {
  final Widget child;

  const HomeLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // Determine current index based on route
    final String location = GoRouterState.of(context).uri.path;
    int currentIndex = 0;
    if (location.startsWith('/home')) {
      currentIndex = 0;
    } else if (location.startsWith('/search')) {
      currentIndex = 1;
    } else if (location.startsWith('/cart')) {
      currentIndex = 2;
    } else if (location.startsWith('/profile')) {
      currentIndex = 3;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true, // This allows the FAB to float "above" the content
      body: SafeArea(
        bottom: false, // Let content scroll behind the bar
        child: child,
      ),
      bottomNavigationBar: PodXBottomNavigationBar(
        currentIndex: currentIndex,
        onFabTap: () => context.push('/customizer'),
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/home');
              break;
            case 1:
              // context.go('/search');
              break;
            case 2:
              // context.go('/cart');
              break;
            case 3:
              // context.go('/profile');
              break;
          }
        },
      ),
    );
  }
}
