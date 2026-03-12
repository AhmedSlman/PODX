import 'package:flutter/material.dart';
import '../widgets/profile_options_list_widget.dart';

class ProfileOptionsSection extends StatelessWidget {
  final VoidCallback onEditAccount;
  final VoidCallback onMyOrders;
  final VoidCallback onMyDesigns;
  final VoidCallback onChangeLanguage;
  final VoidCallback onLogout;

  const ProfileOptionsSection({
    super.key,
    required this.onEditAccount,
    required this.onMyOrders,
    required this.onMyDesigns,
    required this.onChangeLanguage,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return ProfileOptionsListWidget(
      onEditAccount: onEditAccount,
      onMyOrders: onMyOrders,
      onMyDesigns: onMyDesigns,
      onChangeLanguage: onChangeLanguage,
      onLogout: onLogout,
    );
  }
}
