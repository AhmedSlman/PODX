import 'package:flutter/material.dart';
import 'package:podx_flutter/core/localization/l10n/app_localizations.dart';
import 'package:podx_flutter/features/auth/presentation/widgets/register_header_widget.dart';

class RegisterHeaderSection extends StatelessWidget {
  const RegisterHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    var l10n = AppLocalizations.of(context)!;

    return RegisterHeaderWidget(
      logoText: 'PodX.',
      title: l10n.register,
      subtitle: l10n.registerWelcome,
    );
  }
}
