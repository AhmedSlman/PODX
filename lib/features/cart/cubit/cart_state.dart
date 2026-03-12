import 'package:podx_flutter/features/cart/data/model/cart_model.dart';

abstract class CartState {
  const CartState();
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItemModel> items;
  final String? appliedCoupon;

  const CartLoaded({required this.items, this.appliedCoupon});

  double get subtotal => items.fold(0, (sum, item) => sum + item.totalPrice);
  double get discount =>
      appliedCoupon != null ? subtotal * 0.1 : 0.0; // 10% demo discount
  double get shippingFee => items.isEmpty ? 0 : 50.0; // Flat fee demo
  double get total => subtotal - discount + shippingFee;

  CartLoaded copyWith({
    List<CartItemModel>? items,
    String? appliedCoupon,
    bool clearCoupon = false,
  }) {
    return CartLoaded(
      items: items ?? this.items,
      appliedCoupon: clearCoupon ? null : (appliedCoupon ?? this.appliedCoupon),
    );
  }
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);
}

class CartItemAddedSuccess extends CartState {}
