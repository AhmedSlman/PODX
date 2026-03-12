import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import '../../cubit/designs_cubit.dart';
import '../../cubit/designs_state.dart';
import '../widgets/design_library_card_widget.dart';

class DesignsGridSection extends StatelessWidget {
  const DesignsGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DesignsCubit, DesignsState>(
      builder: (context, state) {
        if (state is DesignsLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        } else if (state is DesignsError) {
          return Center(child: Text(state.message));
        } else if (state is DesignsLoaded) {
          if (state.designs.isEmpty) {
            return Center(
              child: Text(
                context.l10n.noDataAvailable,
                style: AppText.s14Medium.withColor(AppColors.textSecondary),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(
              24,
              8,
              24,
              120,
            ), // Bottom padding for navbar constraint
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            itemCount: state.designs.length,
            itemBuilder: (context, index) {
              final design = state.designs[index];
              return DesignLibraryCardWidget(
                title: design.title,
                imageUrl: design.imageUrl,
                designer: design.designer,
                onTap: () {
                  context.push('/designs/details', extra: design);
                },
              );
            },
          );
        }
        return const SizedBox();
      },
    );
  }
}
