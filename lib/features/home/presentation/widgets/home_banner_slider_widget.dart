import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';
import 'package:podx_flutter/features/home/presentation/widgets/home_banner_card.dart';

class HomeBannerSliderWidget extends StatefulWidget {
  final List<HomeItemModel> banners;

  const HomeBannerSliderWidget({super.key, required this.banners});

  @override
  State<HomeBannerSliderWidget> createState() => _HomeBannerSliderWidgetState();
}

class _HomeBannerSliderWidgetState extends State<HomeBannerSliderWidget> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          SizedBox(
            height: 180,
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.banners.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return HomeBannerCard(banner: widget.banners[index]);
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.banners.length,
              (index) => Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index
                      ? AppColors.primary
                      : AppColors.grey200,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
