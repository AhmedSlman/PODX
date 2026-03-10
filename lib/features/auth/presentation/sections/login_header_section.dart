import 'package:flutter/material.dart';
import 'package:podx_flutter/core/localization/l10n/app_localizations.dart';
import 'package:podx_flutter/features/auth/presentation/widgets/login_header_widget.dart';

class LoginHeaderSection extends StatelessWidget {
  const LoginHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    var l10n = AppLocalizations.of(context)!;

    return LoginHeaderWidget(
      logoText: 'PodX.',
      title: l10n.login,
      subtitle: l10n.loginWelcome,
    );
  }
}
