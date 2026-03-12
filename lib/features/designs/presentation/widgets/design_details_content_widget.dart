import 'package:flutter/material.dart';
import '../../data/model/design_model.dart';
import 'design_details_header_widget.dart';
import 'design_info_body_widget.dart';
import 'design_bottom_action_widget.dart';

class DesignDetailsContentWidget extends StatelessWidget {
  final DesignModel design;
  final VoidCallback onCustomizePressed;

  const DesignDetailsContentWidget({
    super.key,
    required this.design,
    required this.onCustomizePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DesignDetailsHeaderWidget(
          imageUrl: design.imageUrl,
          heroTag: 'design_${design.id}',
        ),
        DesignInfoBodyWidget(
          title: design.title,
          price: design.price,
          description: design.description,
          tags: design.tags,
          categoryName: design.categoryName,
          designerName: design.designer,
        ),
        DesignDetailsActionSection(onCustomizePressed: onCustomizePressed),
        const SizedBox(height: 20),
      ],
    );
  }
}

class DesignDetailsActionSection extends StatelessWidget {
  final VoidCallback onCustomizePressed;

  const DesignDetailsActionSection({
    super.key,
    required this.onCustomizePressed,
  });

  @override
  Widget build(BuildContext context) {
    return DesignBottomActionWidget(onCustomizePressed: onCustomizePressed);
  }
}
