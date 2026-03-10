import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/home/cubit/home_cubit.dart';
import 'package:podx_flutter/features/home/presentation/sections/home_header_section.dart';
import 'package:podx_flutter/features/home/presentation/sections/banner_slider_section.dart';
import 'package:podx_flutter/features/home/presentation/sections/home_categories_section.dart';
import 'package:podx_flutter/features/home/presentation/sections/trending_designs_section.dart';
import 'package:podx_flutter/features/home/presentation/sections/featured_collections_section.dart';
import 'package:podx_flutter/features/home/presentation/sections/new_arrivals_section.dart';
import 'package:podx_flutter/features/home/presentation/sections/ready_made_hoodies_section.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is HomeError) {
          return Center(child: Text(state.failure.message));
        }

        if (state is HomeSuccess) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: HomeHeaderSection(),
                ),
                const SizedBox(height: 16),
                const BannerSliderSection(),
                const SizedBox(height: 32),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: HomeCategoriesSection(),
                ),
                const SizedBox(height: 32),
                const FeaturedCollectionsSection(),
                const SizedBox(height: 32),
                const ReadyMadeHoodiesSection(),
                const SizedBox(height: 32),
                const TrendingDesignsSection(),
                const SizedBox(height: 32),
                const NewArrivalsSection(),
                const SizedBox(height: 130),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
