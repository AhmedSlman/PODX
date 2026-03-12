import 'package:flutter/material.dart';
import 'profile_avatar_widget.dart';
import 'profile_info_widget.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final String name;
  final String email;
  final String? imageUrl;

  const ProfileHeaderWidget({
    super.key,
    required this.name,
    required this.email,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 32.0),
      child: Column(
        children: [
          ProfileAvatarWidget(name: name, radius: 54, imageUrl: imageUrl),
          const SizedBox(height: 16),
          ProfileInfoWidget(name: name, email: email),
        ],
      ),
    );
  }
}
