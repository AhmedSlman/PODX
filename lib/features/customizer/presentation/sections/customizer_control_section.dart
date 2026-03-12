import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/sections/customizer_options_section.dart';
import 'package:podx_flutter/features/customizer/presentation/views/design_library_view.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/locator/service_locator.dart';
import 'package:podx_flutter/features/cart/cubit/cart_cubit.dart';
import 'package:podx_flutter/features/cart/data/model/cart_model.dart';
import 'package:podx_flutter/features/cart/router/cart_router.dart';
import 'package:podx_flutter/features/customizer/data/model/customizer_model.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/customizer_control_panel_widget.dart';

class CustomizerControlSection extends StatelessWidget {
  const CustomizerControlSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomizerCubit, CustomizerState>(
      builder: (context, state) {
        if (state is! CustomizerLoaded) return const SizedBox.shrink();

        return CustomizerControlPanelWidget(
          title: context.l10n.customizerProductTitle,
          description: context.l10n.customizerProductDescription,
          price: context.l10n.customizerPrice('850'),
          optionsSection: const CustomizerOptionsSection(),
          addDesignLabel: context.l10n.customizerAddDesign,
          addToCartLabel: context.l10n.customizerAddToCart,
          onAddDesign: () => _showDesignLibrary(context),
          onAddToCart: () {
            final customizerState =
                context.read<CustomizerCubit>().state as CustomizerLoaded;
            final frontDesigns = customizerState.appliedDesigns
                .where((d) => d.side == ProductSide.front)
                .toList();
            final backDesigns = customizerState.appliedDesigns
                .where((d) => d.side == ProductSide.back)
                .toList();

            final item = CartItemModel(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              productId: customizerState.selectedProductId,
              productName: context.l10n.customizerProductTitle,
              imageUrl:
                  'https://images.unsplash.com/photo-1556821840-3a63f95609a7?q=80&w=800&auto=format&fit=crop',
              price: 850.0,
              quantity: 1,
              sizeId: customizerState.selectedSizeId,
              colorId: customizerState.selectedColorId,
              isCustomized: frontDesigns.isNotEmpty || backDesigns.isNotEmpty,
              customDesigns: {
                if (frontDesigns.isNotEmpty) ProductSide.front: frontDesigns,
                if (backDesigns.isNotEmpty) ProductSide.back: backDesigns,
              },
            );

            sl<CartCubit>().addItemToCart(item);
            context.go(CartRouter.cartPath);
          },
        );
      },
    );
  }

  void _showDesignLibrary(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => BlocProvider.value(
        value: context.read<CustomizerCubit>(),
        child: const DesignLibraryView(),
      ),
    );
  }
}
