import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import '../../cubit/designs_cubit.dart';
import '../widgets/design_search_bar_widget.dart';

class DesignsHeaderSection extends StatelessWidget {
  const DesignsHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.designsLibrary,
          style: AppText.s24ExtraBold.withColor(AppColors.textPrimary),
        ),
        const SizedBox(height: 16),
        DesignSearchBarWidget(
          onChanged: (value) {
            context.read<DesignsCubit>().searchDesigns(value);
          },
        ),
      ],
    );
  }
}
