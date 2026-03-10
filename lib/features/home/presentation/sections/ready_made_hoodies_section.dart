import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/home/cubit/home_cubit.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/features/home/presentation/widgets/ready_made_hoodies_list_widget.dart';

class ReadyMadeHoodiesSection extends StatelessWidget {
  const ReadyMadeHoodiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current is HomeSuccess,
      builder: (context, state) {
        if (state is! HomeSuccess) return const SizedBox.shrink();

        return ReadyMadeHoodiesListWidget(
          hoodies: state.data.readyMadeHoodies,
          title: context.l10n.readyMadeHoodies,
          actionText: context.l10n.seeAll,
          onActionTap: () {},
        );
      },
    );
  }
}
