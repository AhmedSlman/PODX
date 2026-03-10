import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/features/cart/presentation/views/cart_view.dart';

class CartRouter {
  static const String cartPath = '/cart';

  static RouteBase get route => GoRoute(
    path: cartPath,
    name: cartPath,
    builder: (context, state) => const CartView(),
  );
}
