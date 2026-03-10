import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/features/customizer/data/model/customizer_model.dart';

class MockupEngineWidget extends StatefulWidget {
  final ProductSide side;
  final List<CustomizerDesign> designs;
  final Rect printArea;
  final Function(String id, Offset position, double scale) onTransform;
  final Function(String id)? onDelete;

  const MockupEngineWidget({
    super.key,
    required this.side,
    required this.designs,
    required this.printArea,
    required this.onTransform,
    this.onDelete,
  });

  @override
  State<MockupEngineWidget> createState() => _MockupEngineWidgetState();
}

class _MockupEngineWidgetState extends State<MockupEngineWidget> {
  @override
  Widget build(BuildContext context) {
    // Filter designs for the current side
    final visibleDesigns = widget.designs
        .where((d) => d.side == widget.side)
        .toList();

    return Center(
      child: Hero(
        tag: 'product_mockup_${widget.side}',
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            gradient: const RadialGradient(
              center: Alignment(0, -0.2),
              colors: [Color(0xFFFBFBFB), Color(0xFFF0F0F0)],
              stops: [0.5, 1.0],
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1. Base Product Image (Premium Hoodie)
              _buildBaseProduct(),

              // 2. Print Area Container (Calculated relative to mockup)
              Center(
                child: Stack(
                  children: [
                    // 3. Transformable Designs
                    ...visibleDesigns.map(
                      (design) => _buildDesignLayer(design),
                    ),
                  ],
                ),
              ),

              // 4. Texture Overlay for Depth
              _buildTextureOverlay(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBaseProduct() {
    final assetPath = widget.side == ProductSide.front
        ? 'assets/mockups/white_hoodie.png'
        : 'assets/mockups/white_hoodie_back.png';

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(assetPath),
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildDesignLayer(CustomizerDesign design) {
    return Positioned(
      left: 100 + design.position.dx,
      top: 150 + design.position.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          widget.onTransform(
            design.id,
            design.position + details.delta,
            design.scale,
          );
        },
        onLongPress: () {
          if (widget.onDelete != null) {
            widget.onDelete!(design.id);
          }
        },
        child: Transform.scale(
          scale: design.scale,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.3),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: Image.network(design.imageUrl, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }

  Widget _buildTextureOverlay() {
    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.black.withValues(alpha: 0.05),
              Colors.transparent,
              Colors.white.withValues(alpha: 0.1),
            ],
          ),
        ),
      ),
    );
  }
}
