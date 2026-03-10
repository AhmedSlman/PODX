import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:podx_flutter/features/customizer/presentation/widgets/mockup_engine_widget.dart';
import 'package:podx_flutter/features/customizer/data/model/customizer_model.dart';

class FullScreenPreviewLayoutWidget extends StatelessWidget {
  final ProductSide side;
  final List<CustomizerDesign> designs;
  final Rect printArea;
  final String label;
  final VoidCallback onClose;
  final void Function(String, Offset, double) onTransform;
  final void Function(String) onDelete;

  const FullScreenPreviewLayoutWidget({
    super.key,
    required this.side,
    required this.designs,
    required this.printArea,
    required this.label,
    required this.onClose,
    required this.onTransform,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.textPrimary, // Dark background for immersion
      body: Stack(
        children: [
          // Immersive Mockup
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: MockupEngineWidget(
                  side: side,
                  designs: designs,
                  printArea: printArea,
                  onTransform: onTransform,
                  onDelete: onDelete,
                ),
              ),
            ),
          ),

          // Controls Overlay
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Close Button
                GestureDetector(
                  onTap: onClose,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.close, color: Colors.white),
                  ),
                ),

                // Label
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    label,
                    style: AppText.s14Medium.withColor(Colors.white),
                  ),
                ),

                // Placeholder for balanced layout
                const SizedBox(width: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
