import 'package:go_router/go_router.dart';
import 'package:podx_flutter/features/cart/presentation/views/cart_view.dart';

class CartRouter {
  static const String cartPath = '/cart';

  static List<RouteBase> get routes => [
    GoRoute(
      path: cartPath,
      name: cartPath,
      builder: (context, state) => const CartView(),
    ),
  ];
}
