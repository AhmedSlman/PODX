import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/home/cubit/home_cubit.dart';
import 'package:podx_flutter/features/home/presentation/widgets/home_banner_slider_widget.dart';

class BannerSliderSection extends StatelessWidget {
  const BannerSliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current is HomeSuccess,
      builder: (context, state) {
        if (state is! HomeSuccess) return const SizedBox.shrink();

        return HomeBannerSliderWidget(banners: state.data.banners);
      },
    );
  }
}
