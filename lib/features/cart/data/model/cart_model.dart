import 'package:equatable/equatable.dart';
import 'package:podx_flutter/features/customizer/data/model/customizer_model.dart';

class CartItemModel extends Equatable {
  final String id;
  final String productId;
  final String productName;
  final double price;
  final String imageUrl;
  final int quantity;
  final String colorId;
  final String sizeId;

  // Customization Data (Optional)
  final bool isCustomized;
  final Map<ProductSide, List<CustomizerDesign>>? customDesigns;

  const CartItemModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.imageUrl,
    required this.quantity,
    required this.colorId,
    required this.sizeId,
    this.isCustomized = false,
    this.customDesigns,
  });

  CartItemModel copyWith({
    String? id,
    String? productId,
    String? productName,
    double? price,
    String? imageUrl,
    int? quantity,
    String? colorId,
    String? sizeId,
    bool? isCustomized,
    Map<ProductSide, List<CustomizerDesign>>? customDesigns,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      quantity: quantity ?? this.quantity,
      colorId: colorId ?? this.colorId,
      sizeId: sizeId ?? this.sizeId,
      isCustomized: isCustomized ?? this.isCustomized,
      customDesigns: customDesigns ?? this.customDesigns,
    );
  }

  double get totalPrice => price * quantity;

  @override
  List<Object?> get props => [
    id,
    productId,
    productName,
    price,
    imageUrl,
    quantity,
    colorId,
    sizeId,
    isCustomized,
    customDesigns,
  ];
}
