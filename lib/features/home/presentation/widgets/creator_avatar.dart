import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

class CreatorAvatar extends StatelessWidget {
  final String name;
  final String? imageUrl;
  final VoidCallback? onTap;

  const CreatorAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 20),
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.grey100,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.borderLight),
                image: (imageUrl != null && imageUrl!.isNotEmpty)
                    ? DecorationImage(
                        image: NetworkImage(imageUrl!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: (imageUrl == null || imageUrl!.isEmpty)
                  ? const Icon(
                      Icons.person,
                      color: AppColors.textMuted,
                      size: 32,
                    )
                  : null,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: 72,
              child: Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.s12Bold.withColor(AppColors.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
