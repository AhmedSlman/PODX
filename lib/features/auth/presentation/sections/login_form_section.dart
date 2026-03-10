import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/localization/l10n/app_localizations.dart';
import 'package:podx_flutter/features/auth/presentation/widgets/login_form_widget.dart';

class LoginFormSection extends StatelessWidget {
  const LoginFormSection({super.key});

  @override
  Widget build(BuildContext context) {
    var l10n = AppLocalizations.of(context)!;

    return LoginFormWidget(
      emailLabel: l10n.loginEmailHint,
      emailHint: l10n.loginEmailPlaceholder,
      passwordLabel: l10n.loginPasswordHint,
      passwordHint: l10n.loginPasswordPlaceholder,
      forgotPasswordText: l10n.forgotPassword,
      loginButtonText: l10n.login,
      googleButtonText: l10n.continueWithGoogle,
      dontHaveAccountText: l10n.dontHaveAccount,
      registerText: l10n.register,
      onLoginPressed: () {
        // TODO: call AuthCubit
      },
      onGooglePressed: () {},
      onForgotPasswordPressed: () {},
      onRegisterPressed: () => context.go('/sign-up'),
    );
  }
}
