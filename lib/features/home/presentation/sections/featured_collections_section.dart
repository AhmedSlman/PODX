import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/home/cubit/home_cubit.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/features/home/presentation/widgets/featured_collections_list_widget.dart';

class FeaturedCollectionsSection extends StatelessWidget {
  const FeaturedCollectionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current is HomeSuccess,
      builder: (context, state) {
        if (state is! HomeSuccess) return const SizedBox.shrink();

        return FeaturedCollectionsListWidget(
          collections: state.data.featuredCollections,
          title: context.l10n.featuredCollections,
          actionText: context.l10n.seeAll,
          onActionTap: () {},
        );
      },
    );
  }
}
