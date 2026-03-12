import 'package:flutter/material.dart';
import 'profile_option_tile_widget.dart';
import 'profile_options_container_widget.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/extensions/l10n_extension.dart';

class ProfileOptionsListWidget extends StatelessWidget {
  final VoidCallback onEditAccount;
  final VoidCallback onMyOrders;
  final VoidCallback onMyDesigns;
  final VoidCallback onChangeLanguage;
  final VoidCallback onLogout;

  const ProfileOptionsListWidget({
    super.key,
    required this.onEditAccount,
    required this.onMyOrders,
    required this.onMyDesigns,
    required this.onChangeLanguage,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return ProfileOptionsContainerWidget(
      child: Column(
        children: [
          ProfileOptionTileWidget(
            icon: Icons.person_outline_rounded,
            title: context.l10n.profileEditAccount,
            onTap: onEditAccount,
          ),
          ProfileOptionTileWidget(
            icon: Icons.shopping_bag_outlined,
            title: context.l10n.profileMyOrders,
            onTap: onMyOrders,
          ),
          ProfileOptionTileWidget(
            icon: Icons.grid_view_rounded,
            title: context.l10n.profileMyDesigns,
            onTap: onMyDesigns,
          ),
          ProfileOptionTileWidget(
            icon: Icons.translate_rounded,
            title: context.l10n.profileChangeLanguage,
            onTap: onChangeLanguage,
          ),
          ProfileOptionTileWidget(
            icon: Icons.logout_rounded,
            title: context.l10n.profileLogout,
            iconColor: AppColors.danger,
            textColor: AppColors.danger,
            showDivider: false,
            onTap: onLogout,
          ),
        ],
      ),
    );
  }
}
