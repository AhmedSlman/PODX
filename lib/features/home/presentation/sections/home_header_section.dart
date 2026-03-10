import 'package:flutter/material.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/features/home/presentation/widgets/home_header_widget.dart';

class HomeHeaderSection extends StatelessWidget {
  const HomeHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeHeaderWidget(
      welcomeText: context.l10n.homeWelcomeBack(''),
      brandText: context.l10n.appTitle,
      onNotificationTap: () {
        // Handle notification tap logic here
      },
    );
  }
}
