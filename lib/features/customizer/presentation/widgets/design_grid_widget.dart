import 'package:flutter/material.dart';
import 'package:podx_flutter/features/customizer/data/model/customizer_model.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/design_item_widget.dart';

class DesignGridWidget extends StatelessWidget {
  final List<DesignItem> designs;
  final void Function(DesignItem) onDesignTapped;

  const DesignGridWidget({
    super.key,
    required this.designs,
    required this.onDesignTapped,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: designs.length,
      itemBuilder: (context, index) {
        final design = designs[index];
        return DesignItemWidget(
          imageUrl: design.imageUrl,
          onTap: () => onDesignTapped(design),
        );
      },
    );
  }
}
