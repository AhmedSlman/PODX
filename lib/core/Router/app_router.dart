import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/core/utils/extensions.dart';
import 'package:podx_flutter/features/profile/router/profile_router.dart';

import 'router_names.dart';
import 'package:podx_flutter/features/auth/router/auth_router.dart';
import 'package:podx_flutter/features/home/router/home_router.dart';
import 'package:podx_flutter/features/customizer/router/customizer_router.dart';
import 'package:podx_flutter/features/cart/router/cart_router.dart';
import 'package:podx_flutter/features/designs/router/designs_router.dart';
import 'package:podx_flutter/features/home/presentation/views/home_layout.dart';

/// GoRouter configuration
class AppRouter {
  static String initialRoute = AppRoutes.splash;

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,

    observers: [BotToastNavigatorObserver(), FlutterSmartDialog.observer],
    routes: [
      // Auth routes (outside the main layout)
      ...AuthRouter.routes,
      ...CustomizerRouter.routes,

      // Main app layout with bottom navigation
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return HomeLayout(navigationShell: navigationShell);
        },
        branches: [
          // Branch 0: Home
          StatefulShellBranch(routes: HomeRouter.routes),
          // Branch 1: Designs Library
          StatefulShellBranch(routes: DesignsRouter.routes),
          // Branch 2: Cart
          StatefulShellBranch(routes: CartRouter.routes),
          // Branch 3: Profile
          StatefulShellBranch(routes: ProfileRouter.routes),
        ],
      ),
    ],

    // Error page
    errorPageBuilder: (context, state) {
      final ThemeData theme = Theme.of(context);
      return MaterialPage(
        key: state.pageKey,
        child: Scaffold(
          appBar: AppBar(title: Text(context.l10n.error)),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 80, color: Colors.red),
                16.ph,
                Text(
                  context.l10n.pageNotFound,
                  style: theme.textTheme.headlineSmall,
                ),
                8.ph,
                Text(state.uri.toString(), style: theme.textTheme.bodySmall),
                24.ph,
                ElevatedButton(
                  onPressed: () => context.go(AppRoutes.splash),
                  child: Text(context.l10n.backToHome),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
