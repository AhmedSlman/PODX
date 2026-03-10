import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/design_categories_list_widget.dart';

class DesignCategoriesSection extends StatelessWidget {
  const DesignCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomizerCubit, CustomizerState>(
      builder: (context, state) {
        if (state is! CustomizerLoaded) return const SizedBox.shrink();

        return DesignCategoriesListWidget(
          categories: state.designCategories,
          selectedCategory: state.selectedDesignCategory,
          onCategorySelected: (category) =>
              context.read<CustomizerCubit>().changeDesignCategory(category),
        );
      },
    );
  }
}
