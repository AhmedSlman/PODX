import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';
import 'package:podx_flutter/core/common/widgets/section_header.dart';

class ReadyMadeHoodiesListWidget extends StatelessWidget {
  final List<HomeItemModel> hoodies;
  final String title;
  final String actionText;
  final VoidCallback? onActionTap;

  const ReadyMadeHoodiesListWidget({
    super.key,
    required this.hoodies,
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
          height: 290,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: hoodies.length,
            itemBuilder: (context, index) {
              final hoodie = hoodies[index];
              return Container(
                width: 170,
                margin: const EdgeInsets.only(right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: CachedNetworkImage(
                            imageUrl: hoodie.imageUrl ?? '',
                            height: 200,
                            width: 170,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primary.withValues(alpha: 0.2),
                              ),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error_outline),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'NEW',
                              style: AppText.s10Bold.withColor(AppColors.white),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          right: 12,
                          child: GestureDetector(
                            onTap: () {},
                            child: Container(
                              height: 36,
                              width: 36,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.add_shopping_cart_rounded,
                                size: 18,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      hoodie.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.s14Bold.withColor(AppColors.textPrimary),
                    ),
                    const SizedBox(height: 4),
                    if (hoodie.price != null)
                      Text(
                        hoodie.price!,
                        style: AppText.s14SemiBold.withColor(
                          AppColors.textSecondary,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
