import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/core/locator/service_locator.dart';
import 'package:podx_flutter/features/cart/cubit/cart_cubit.dart';
import 'package:podx_flutter/features/cart/presentation/sections/cart_items_section.dart';
import 'package:podx_flutter/features/cart/presentation/sections/order_summary_section.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CartCubit>()..fetchCartItems(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            context.l10n.cartTitle,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, size: 24),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/home');
              }
            },
          ),
        ),
        body: const CartItemsSection(),
        bottomNavigationBar: const OrderSummarySection(),
      ),
    );
  }
}
