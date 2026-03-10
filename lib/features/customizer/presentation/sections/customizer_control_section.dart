import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/sections/customizer_options_section.dart';
import 'package:podx_flutter/features/customizer/presentation/views/design_library_view.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/customizer_control_panel_widget.dart';

class CustomizerControlSection extends StatelessWidget {
  const CustomizerControlSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomizerCubit, CustomizerState>(
      builder: (context, state) {
        return CustomizerControlPanelWidget(
          title: context.l10n.customizerProductTitle,
          description: context.l10n.customizerProductDescription,
          price: context.l10n.customizerPrice('850'),
          optionsSection: const CustomizerOptionsSection(),
          addDesignLabel: context.l10n.customizerAddDesign,
          addToCartLabel: context.l10n.customizerAddToCart,
          onAddDesign: () => _showDesignLibrary(context),
          onAddToCart: () {
            // TODO: Save and move to cart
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
