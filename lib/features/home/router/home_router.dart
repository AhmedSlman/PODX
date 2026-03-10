import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/Router/router_names.dart';
import 'package:podx_flutter/core/locator/service_locator.dart';
import 'package:podx_flutter/features/home/cubit/home_cubit.dart';
import 'package:podx_flutter/features/home/presentation/views/home_view.dart';

class HomeRouter {
  static final List<GoRoute> routes = [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => BlocProvider<HomeCubit>(
        create: (context) => sl<HomeCubit>()..loadHomeData(),
        child: const HomeView(),
      ),
    ),
  ];
}
