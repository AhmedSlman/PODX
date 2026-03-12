import 'package:flutter/material.dart';
import 'package:podx_flutter/core/common/widgets/podx_button.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';

class DesignBottomActionWidget extends StatelessWidget {
  final VoidCallback onCustomizePressed;

  const DesignBottomActionWidget({super.key, required this.onCustomizePressed});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: PodXButton(
        text: l10n.designApply,
        onPressed: onCustomizePressed,
        isFullWidth: true,
      ),
    );
  }
}
