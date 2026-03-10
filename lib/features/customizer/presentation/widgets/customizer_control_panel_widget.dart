import 'package:flutter/material.dart';
import 'package:podx_flutter/core/common/widgets/podx_button.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/customizer_bottom_panel_widget.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/product_price_info_widget.dart';

class CustomizerControlPanelWidget extends StatelessWidget {
  final String title;
  final String description;
  final String price;
  final Widget optionsSection; // Nested section or widget
  final String addDesignLabel;
  final String addToCartLabel;
  final VoidCallback onAddDesign;
  final VoidCallback onAddToCart;

  const CustomizerControlPanelWidget({
    super.key,
    required this.title,
    required this.description,
    required this.price,
    required this.optionsSection,
    required this.addDesignLabel,
    required this.addToCartLabel,
    required this.onAddDesign,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return CustomizerBottomPanelWidget(
      children: [
        ProductPriceInfoWidget(
          title: title,
          description: description,
          price: price,
        ),
        const SizedBox(height: 20),
        optionsSection,
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
          child: Row(
            children: [
              Expanded(
                child: PodXButton(
                  text: addDesignLabel,
                  onPressed: onAddDesign,
                  type: PodXButtonType.outline,
                  icon: Icons.add_photo_alternate_rounded,
                  isFullWidth: true,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: PodXButton(
                  text: addToCartLabel,
                  onPressed: onAddToCart,
                  type: PodXButtonType.primary,
                  isFullWidth: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
