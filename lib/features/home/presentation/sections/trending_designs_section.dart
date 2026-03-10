import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/home/cubit/home_cubit.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/features/home/presentation/widgets/trending_designs_list_widget.dart';

class TrendingDesignsSection extends StatelessWidget {
  const TrendingDesignsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current is HomeSuccess,
      builder: (context, state) {
        if (state is! HomeSuccess) return const SizedBox.shrink();

        return TrendingDesignsListWidget(
          designs: state.data.trendingDesigns,
          title: context.l10n.homeTrending,
          actionText: context.l10n.seeAll,
          onActionTap: () {},
        );
      },
    );
  }
}
