import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/color_picker_widget.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/size_picker_widget.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/customizer_options_widget.dart';

class CustomizerOptionsSection extends StatelessWidget {
  const CustomizerOptionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomizerCubit, CustomizerState>(
      builder: (context, state) {
        if (state is! CustomizerLoaded) return const SizedBox.shrink();

        return CustomizerOptionsWidget(
          colorPicker: ColorPickerWidget(
            selectedColorId: state.selectedColorId,
            onColorChanged: (id) =>
                context.read<CustomizerCubit>().changeColor(id),
          ),
          sizePicker: SizePickerWidget(
            selectedSizeId: state.selectedSizeId,
            onSizeChanged: (size) =>
                context.read<CustomizerCubit>().changeSize(size),
          ),
        );
      },
    );
  }
}
