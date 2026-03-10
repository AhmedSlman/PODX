import 'package:flutter/material.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:podx_flutter/features/customizer/presentation/sections/design_categories_section.dart';
import 'package:podx_flutter/features/customizer/presentation/sections/design_grid_section.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/design_library_layout_widget.dart';

class DesignLibraryView extends StatelessWidget {
  const DesignLibraryView({super.key});

  @override
  Widget build(BuildContext context) {
    return DesignLibraryLayoutWidget(
      title: context.l10n.customizerDesignLibrary,
      searchHint: context.l10n.customizerSearchDesigns,
      onClose: () => Navigator.pop(context),
      onSearchChanged: (value) {
        // TODO: Search in Cubit
      },
      categoriesSection: const DesignCategoriesSection(),
      gridSection: const DesignGridSection(),
    );
  }
}
