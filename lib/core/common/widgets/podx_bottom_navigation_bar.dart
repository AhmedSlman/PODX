import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';

class PodXBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final VoidCallback onFabTap;

  const PodXBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onFabTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent, // EXPLICITLY transparent to avoid any ghosting
      height: 120, // Increased height to accommodate FAB and floating effect
      padding: const EdgeInsets.only(bottom: 24, left: 24, right: 24),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // White Floating Bar
          Container(
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(
                color: AppColors.grey200,
                width: 1,
              ), // White border
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                // BoxShadow(
                //   color: Colors.black.withOpacity(0.08),
                //   blurRadius: 20,
                //   offset: const Offset(0, 8),
                // ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  isActive: currentIndex == 0,
                  onTap: () => onTap(0),
                ),
                _NavItem(
                  icon: Icons.style_rounded,
                  isActive: currentIndex == 1,
                  onTap: () => onTap(1),
                ),
                // Gap for FAB
                const SizedBox(width: 48),
                _NavItem(
                  icon: Icons.shopping_cart_rounded,
                  isActive: currentIndex == 2,
                  onTap: () => onTap(2),
                ),
                _NavItem(
                  icon: Icons.person_rounded,
                  isActive: currentIndex == 3,
                  onTap: () => onTap(3),
                ),
              ],
            ),
          ),

          // Center FAB (+)
          Positioned(
            bottom: 32, // Floating above the bar
            child: GestureDetector(
              onTap: onFabTap,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xFF222222), // Dark as in image
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.add, color: AppColors.white, size: 28),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.textPrimary : AppColors.textHint,
            size: 26,
          ),
          const SizedBox(height: 4),
          // Active dot indicator
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: isActive ? AppColors.textPrimary : Colors.transparent,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
