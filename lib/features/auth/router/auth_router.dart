import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/Router/router_names.dart';
import 'package:podx_flutter/features/auth/cubit/auth_cubit.dart';
import 'package:podx_flutter/features/auth/di/auth_di.dart';
import 'package:podx_flutter/features/auth/presentation/views/login_view.dart';
import 'package:podx_flutter/features/auth/presentation/views/register_view.dart';

class AuthRouter {
  static final List<GoRoute> routes = [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => BlocProvider<AuthCubit>(
        create: (context) => locator<AuthCubit>(),
        child: const LoginView(),
      ),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      builder: (context, state) => BlocProvider<AuthCubit>(
        create: (context) => locator<AuthCubit>(),
        child: const RegisterView(),
      ),
    ),
  ];
}
