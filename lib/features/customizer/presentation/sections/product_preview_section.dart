import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/mockup_engine_widget.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/product_side_switcher_widget.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/full_screen_button_widget.dart';
import 'package:podx_flutter/features/customizer/presentation/views/full_screen_preview_view.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/customizer_preview_layout_widget.dart';

class ProductPreviewSection extends StatelessWidget {
  const ProductPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomizerCubit, CustomizerState>(
      builder: (context, state) {
        if (state is CustomizerLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is CustomizerLoaded) {
          return CustomizerPreviewLayoutWidget(
            mockupEngine: MockupEngineWidget(
              side: state.currentSide,
              designs: state.appliedDesigns,
              printArea: state.printArea,
              onTransform: (id, pos, scale) {
                context.read<CustomizerCubit>().updateDesignTransform(
                  id,
                  position: pos,
                  scale: scale,
                );
              },
              onDelete: (id) {
                context.read<CustomizerCubit>().removeDesign(id);
              },
            ),
            fullScreenButton: FullScreenButtonWidget(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FullScreenPreviewView(
                      cubit: context.read<CustomizerCubit>(),
                    ),
                  ),
                );
              },
            ),
            sideSwitcher: ProductSideSwitcherWidget(
              currentSide: state.currentSide,
              onToggle: () => context.read<CustomizerCubit>().toggleSide(),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
