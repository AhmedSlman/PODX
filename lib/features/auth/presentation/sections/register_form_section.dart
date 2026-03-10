import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/localization/l10n/app_localizations.dart';
import 'package:podx_flutter/features/auth/presentation/widgets/register_form_widget.dart';

class RegisterFormSection extends StatelessWidget {
  const RegisterFormSection({super.key});

  @override
  Widget build(BuildContext context) {
    var l10n = AppLocalizations.of(context)!;

    return RegisterFormWidget(
      nameLabel: l10n.registerNameHint,
      nameHint: l10n.registerNamePlaceholder,
      emailLabel: l10n.loginEmailHint,
      emailHint: l10n.loginEmailPlaceholder,
      passwordLabel: l10n.loginPasswordHint,
      passwordHint: l10n.loginPasswordPlaceholder,
      registerButtonText: l10n.register,
      googleButtonText: l10n.continueWithGoogle,
      alreadyHaveAccountText: l10n.alreadyHaveAccount,
      loginText: l10n.login,
      onRegisterPressed: () {
        // TODO: call AuthCubit for registration
      },
      onGooglePressed: () {},
      onLoginPressed: () => context.go('/login'),
    );
  }
}
