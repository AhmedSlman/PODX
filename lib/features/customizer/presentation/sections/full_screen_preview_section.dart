import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/full_screen_preview_layout_widget.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

class FullScreenPreviewSection extends StatelessWidget {
  const FullScreenPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomizerCubit, CustomizerState>(
      builder: (context, state) {
        if (state is! CustomizerLoaded) return const SizedBox.shrink();

        return FullScreenPreviewLayoutWidget(
          side: state.currentSide,
          designs: state.appliedDesigns,
          printArea: state.printArea,
          label: context.l10n.customizerImmersiveView,
          onClose: () => Navigator.pop(context),
          onTransform: (id, pos, scale) => context
              .read<CustomizerCubit>()
              .updateDesignTransform(id, position: pos, scale: scale),
          onDelete: (id) => context.read<CustomizerCubit>().removeDesign(id),
        );
      },
    );
  }
}
