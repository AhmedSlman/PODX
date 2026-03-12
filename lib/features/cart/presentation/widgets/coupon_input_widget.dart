import 'package:flutter/material.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/utils/extensions.dart';

class CouponInputWidget extends StatefulWidget {
  final String? appliedCoupon;
  final Function(String) onApply;

  const CouponInputWidget({
    super.key,
    this.appliedCoupon,
    required this.onApply,
  });

  @override
  State<CouponInputWidget> createState() => _CouponInputWidgetState();
}

class _CouponInputWidgetState extends State<CouponInputWidget> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.appliedCoupon ?? '');
  }

  @override
  void didUpdateWidget(covariant CouponInputWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.appliedCoupon != oldWidget.appliedCoupon) {
      _controller.text = widget.appliedCoupon ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasCoupon =
        widget.appliedCoupon != null && widget.appliedCoupon!.isNotEmpty;

    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.grey100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: hasCoupon ? AppColors.success : AppColors.transparent,
              ),
            ),
            child: TextField(
              controller: _controller,
              enabled: !hasCoupon,
              decoration: InputDecoration(
                hintText: context.l10n.cartPromoHint,
                border: InputBorder.none,
                hintStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textHint,
                ),
              ),
            ),
          ),
        ),
        12.pw,
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: hasCoupon
                ? () {
                    _controller.clear();
                    widget.onApply('');
                  }
                : () {
                    if (_controller.text.trim().isNotEmpty) {
                      widget.onApply(_controller.text.trim());
                    }
                  },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(
                0,
                48,
              ), // Overrides global double.infinity
              padding: const EdgeInsets.symmetric(horizontal: 16),
              backgroundColor: hasCoupon ? AppColors.white : AppColors.primary,
              foregroundColor: hasCoupon ? AppColors.danger : AppColors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: hasCoupon ? AppColors.danger : Colors.transparent,
                ),
              ),
            ),
            child: Text(
              hasCoupon
                  ? context.l10n.cartPromoRemove
                  : context.l10n.cartPromoApply,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
