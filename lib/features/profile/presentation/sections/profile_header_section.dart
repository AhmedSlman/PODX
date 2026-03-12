import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/profile_cubit.dart';
import '../widgets/profile_header_widget.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/extensions/l10n_extension.dart';

class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) =>
          current is ProfileLoaded ||
          current is ProfileLoading ||
          current is ProfileError,
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 40.0),
            child: Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        if (state is ProfileError) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 40.0),
            child: Center(
              child: Text(
                '${context.l10n.profileErrorLoading}: ${state.message}',
                style: AppText.s14.copyWith(color: AppColors.danger),
              ),
            ),
          );
        }

        if (state is ProfileLoaded) {
          final user = state.user;
          return ProfileHeaderWidget(name: user.name, email: user.email);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
