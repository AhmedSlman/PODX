import 'package:flutter/material.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/utils/extensions.dart';

class OrderTotalsWidget extends StatelessWidget {
  final double subtotal;
  final double discount;
  final double shippingFee;
  final double total;

  const OrderTotalsWidget({
    super.key,
    required this.subtotal,
    required this.discount,
    required this.shippingFee,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        _buildRow(context.l10n.cartSubtotal, subtotal, context, theme),
        8.ph,
        if (discount > 0) ...[
          _buildRow(
            context.l10n.cartDiscount,
            discount,
            context,
            theme,
            isDiscount: true,
          ),
          8.ph,
        ],
        _buildRow(context.l10n.cartShipping, shippingFee, context, theme),
        16.ph,
        const Divider(color: AppColors.borderLight, height: 1),
        16.ph,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.l10n.cartTotal,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              context.l10n.cartPrice(total.toStringAsFixed(2)),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRow(
    String label,
    double value,
    BuildContext context,
    ThemeData theme, {
    bool isDiscount = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          isDiscount
              ? '-${context.l10n.cartPrice(value.toStringAsFixed(2))}'
              : context.l10n.cartPrice(value.toStringAsFixed(2)),
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDiscount ? AppColors.success : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
