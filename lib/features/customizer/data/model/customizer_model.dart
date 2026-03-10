import 'dart:ui';

enum ProductSide { front, back }

class CustomizerDesign {
  final String id;
  final String imageUrl;
  final Offset position;
  final double scale;
  final double rotation;
  final ProductSide side;

  CustomizerDesign({
    required this.id,
    required this.imageUrl,
    this.position = Offset.zero,
    this.scale = 1.0,
    this.rotation = 0.0,
    this.side = ProductSide.front,
  });

  CustomizerDesign copyWith({
    Offset? position,
    double? scale,
    double? rotation,
    ProductSide? side,
  }) {
    return CustomizerDesign(
      id: id,
      imageUrl: imageUrl,
      position: position ?? this.position,
      scale: scale ?? this.scale,
      rotation: rotation ?? this.rotation,
      side: side ?? this.side,
    );
  }
}

class DesignItem {
  final String id;
  final String imageUrl;
  final String category;

  DesignItem({
    required this.id,
    required this.imageUrl,
    required this.category,
  });
}
