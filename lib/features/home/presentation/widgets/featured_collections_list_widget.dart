import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';
import 'package:podx_flutter/core/common/widgets/section_header.dart';

class FeaturedCollectionsListWidget extends StatelessWidget {
  final List<HomeItemModel> collections;
  final String title;
  final String actionText;
  final VoidCallback? onActionTap;

  const FeaturedCollectionsListWidget({
    super.key,
    required this.collections,
    required this.title,
    required this.actionText,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SectionHeader(
            title: title,
            actionText: actionText,
            onActionTap: onActionTap,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: collections.length,
            itemBuilder: (context, index) {
              final collection = collections[index];
              return Container(
                width: 280,
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(
                      collection.imageUrl ?? '',
                    ),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withValues(alpha: 0.35),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        collection.title,
                        style: AppText.s20Bold.withColor(AppColors.white),
                      ),
                      const SizedBox(height: 4),
                      if (collection.subtitle != null)
                        Text(
                          collection.subtitle!,
                          style: AppText.s12Medium.withColor(
                            AppColors.white.withValues(alpha: 0.85),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
