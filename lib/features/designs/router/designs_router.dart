import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/Router/app_router.dart';
import '../../../core/locator/service_locator.dart';
import '../cubit/designs_cubit.dart';
import '../presentation/views/designs_view.dart';
import '../presentation/views/design_details_view.dart';
import '../data/model/design_model.dart';

class DesignsRouter {
  static const String designsPath = '/designs';

  static final List<RouteBase> routes = [
    GoRoute(
      path: designsPath,
      builder: (context, state) => BlocProvider.value(
        value: sl<DesignsCubit>()..fetchInitialData(),
        child: const DesignsView(),
      ),
      routes: [
        GoRoute(
          path: 'details',
          parentNavigatorKey: AppRouter.navigatorKey, // Open in root navigator
          builder: (context, state) {
            final design = state.extra as DesignModel;
            return DesignDetailsView(design: design);
          },
        ),
      ],
    ),
  ];
}
