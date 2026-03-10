import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/core/locator/service_locator.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/sections/customizer_control_section.dart';
import 'package:podx_flutter/features/customizer/presentation/sections/product_preview_section.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/customizer_layout_widget.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

class CustomizerView extends StatelessWidget {
  final String? productId;
  const CustomizerView({super.key, this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CustomizerCubit>()..initCustomizer(productId),
      child: Builder(
        builder: (context) {
          return CustomizerLayoutWidget(
            title: context.l10n.customizerTitle,
            doneLabel: context.l10n.customizerDone,
            onBack: () => Navigator.pop(context),
            onDone: () {
              // TODO: Save and move to cart
            },
            previewSection: const ProductPreviewSection(),
            controlSection: const CustomizerControlSection(),
          );
        },
      ),
    );
  }
}
