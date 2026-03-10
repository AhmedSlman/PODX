import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/Router/router_names.dart';
import 'package:podx_flutter/features/customizer/presentation/views/customizer_view.dart';

class CustomizerRouter {
  static final List<GoRoute> routes = [
    GoRoute(
      path: AppRoutes.customizer,
      builder: (context, state) => const CustomizerView(),
    ),
  ];
}
