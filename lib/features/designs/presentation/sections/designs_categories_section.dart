import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/designs_cubit.dart';
import '../../cubit/designs_state.dart';
import '../widgets/category_chip_widget.dart';

class DesignsCategoriesSection extends StatelessWidget {
  const DesignsCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DesignsCubit, DesignsState>(
      builder: (context, state) {
        if (state is DesignsLoaded) {
          final categories = state.categories;
          return SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              clipBehavior: Clip.none,
              itemCount: categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final category = categories[index];
                return CategoryChipWidget(
                  label: category.name,
                  isSelected: state.selectedCategoryId == category.id,
                  onTap: () {
                    context.read<DesignsCubit>().selectCategory(category.id);
                  },
                );
              },
            ),
          );
        }
        return const SizedBox(
          height: 48,
        ); // Placeholder or shimmer can be added here
      },
    );
  }
}
