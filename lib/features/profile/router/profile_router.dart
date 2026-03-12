import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/Router/router_names.dart';
import '../presentation/views/profile_view.dart';

class ProfileRouter {
  static final List<GoRoute> routes = [
    GoRoute(
      path: AppRoutes.profile,
      name: AppRoutes.profile,
      builder: (BuildContext context, GoRouterState state) {
        return const ProfileView();
      },
      routes: [
        // Nested routes for profile actions can go here later (e.g., Edit Account, Settings)
      ],
    ),
  ];
}
