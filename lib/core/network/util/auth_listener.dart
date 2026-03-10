import '../../../core/services/alerts.dart';
import '../../Router/app_router.dart';
import '../../locator/service_locator.dart';
import '../interceptors/auth_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:podx_flutter/core/common/widgets/podx_button.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

/// Sets up a listener for unauthorized (401) events from the AuthInterceptor.
/// This should be called in the `main` function or the root widget's `initState`.
void setupAuthListener() {
  sl<AuthInterceptor>().onUnauthorized.listen((_) {
    final context = AppRouter.navigatorKey.currentContext;
    if (context != null && context.mounted) {
      Alerts.bottomSheet(
        context,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Session Expired',
                style: AppText.s20Bold.withColor(AppColors.textPrimary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Please log in again to continue using the app.',
                style: AppText.s14.withColor(AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              PodXButton(
                text: 'Go to Login',
                onPressed: () {
                  context.pop();
                  context.go('/login');
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
    }
  });
}
