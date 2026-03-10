import 'package:flutter/material.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';
import 'package:podx_flutter/features/home/presentation/widgets/design_card.dart';
import 'package:podx_flutter/core/common/widgets/section_header.dart';

class TrendingDesignsListWidget extends StatelessWidget {
  final List<HomeItemModel> designs;
  final String title;
  final String actionText;
  final VoidCallback? onActionTap;

  const TrendingDesignsListWidget({
    super.key,
    required this.designs,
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
          height: 230,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 24),
            itemCount: designs.length,
            itemBuilder: (context, index) {
              final design = designs[index];
              return DesignCard(
                title: design.title,
                designer: design.designer ?? 'Unknown',
                imageUrl: design.imageUrl ?? '',
                onTap: () {},
              );
            },
          ),
        ),
      ],
    );
  }
}
