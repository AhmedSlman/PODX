import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/cart/cubit/cart_cubit.dart';
import 'package:podx_flutter/features/cart/cubit/cart_state.dart';
import 'package:podx_flutter/features/cart/presentation/widgets/order_summary_widget.dart';

class OrderSummarySection extends StatelessWidget {
  const OrderSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        if (state is! CartLoaded || state.items.isEmpty) {
          return const SizedBox.shrink();
        }

        return OrderSummaryWidget(
          subtotal: state.subtotal,
          discount: state.discount,
          shippingFee: state.shippingFee,
          total: state.total,
          appliedCoupon: state.appliedCoupon,
          onApplyCoupon: (code) => context.read<CartCubit>().applyCoupon(code),
          onCheckout: () {
            // Navigate to checkout
          },
        );
      },
    );
  }
}
