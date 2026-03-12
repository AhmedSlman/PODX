import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/features/cart/cubit/cart_cubit.dart';
import 'package:podx_flutter/features/cart/cubit/cart_state.dart';
import 'package:podx_flutter/features/cart/presentation/widgets/cart_empty_state_widget.dart';
import 'package:podx_flutter/features/cart/presentation/widgets/cart_items_list_widget.dart';

class CartItemsSection extends StatelessWidget {
  const CartItemsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        if (state is CartLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is CartError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: AppColors.danger),
            ),
          );
        } else if (state is CartLoaded) {
          if (state.items.isEmpty) {
            return const CartEmptyStateWidget();
          }
          return CartItemsListWidget(
            items: state.items,
            onIncrement: (id) => context.read<CartCubit>().updateQuantity(
              id,
              state.items.firstWhere((i) => i.id == id).quantity + 1,
            ),
            onDecrement: (id) => context.read<CartCubit>().updateQuantity(
              id,
              state.items.firstWhere((i) => i.id == id).quantity - 1,
            ),
            onRemove: (id) => context.read<CartCubit>().removeItem(id),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
