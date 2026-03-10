import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/design_grid_widget.dart';

class DesignGridSection extends StatelessWidget {
  const DesignGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomizerCubit, CustomizerState>(
      builder: (context, state) {
        if (state is! CustomizerLoaded) return const SizedBox.shrink();

        return DesignGridWidget(
          designs: state.filteredDesigns,
          onDesignTapped: (design) {
            context.read<CustomizerCubit>().addDesign(
              design.id,
              design.imageUrl,
            );
            Navigator.pop(context);
          },
        );
      },
    );
  }
}
