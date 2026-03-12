import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/model/design_model.dart';
import '../widgets/design_details_content_widget.dart';

class DesignDetailsSection extends StatelessWidget {
  final DesignModel design;

  const DesignDetailsSection({super.key, required this.design});

  @override
  Widget build(BuildContext context) {
    return DesignDetailsContentWidget(
      design: design,
      onCustomizePressed: () {
        context.push('/customizer');
      },
    );
  }
}
