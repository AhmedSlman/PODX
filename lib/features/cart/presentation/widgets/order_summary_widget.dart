import 'package:flutter/material.dart';
import 'package:podx_flutter/core/common/widgets/podx_button.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/utils/extensions.dart';
import 'package:podx_flutter/features/cart/presentation/widgets/coupon_input_widget.dart';
import 'package:podx_flutter/features/cart/presentation/widgets/order_totals_widget.dart';

class OrderSummaryWidget extends StatelessWidget {
  final double subtotal;
  final double discount;
  final double shippingFee;
  final double total;
  final String? appliedCoupon;
  final Function(String) onApplyCoupon;
  final VoidCallback onCheckout;

  const OrderSummaryWidget({
    super.key,
    required this.subtotal,
    required this.discount,
    required this.shippingFee,
    required this.total,
    this.appliedCoupon,
    required this.onApplyCoupon,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: AppColors.borderLight.withValues(alpha: 0.5),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Coupon Input
            CouponInputWidget(
              appliedCoupon: appliedCoupon,
              onApply: onApplyCoupon,
            ),
            16.ph,
            // Order Totals
            OrderTotalsWidget(
              subtotal: subtotal,
              discount: discount,
              shippingFee: shippingFee,
              total: total,
            ),
            16.ph,
            // Checkout Button
            PodXButton(
              text: context.l10n.cartProceedCheckout,
              onPressed: onCheckout,
            ),
          ],
        ),
      ),
    );
  }
}
