import 'package:podx_flutter/features/cart/data/model/cart_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<bool> addItem(CartItemModel item);
  Future<bool> removeItem(String itemId);
  Future<bool> updateQuantity(String itemId, int quantity);
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  // In a real app, this would use Hive or SecureStorage.
  // For MVP, we use an in-memory store.
  final List<CartItemModel> _cartItems = [];

  @override
  Future<List<CartItemModel>> getCartItems() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_cartItems);
  }

  @override
  Future<bool> addItem(CartItemModel item) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final existingIndex = _cartItems.indexWhere((i) => i.id == item.id);
    if (existingIndex >= 0) {
      _cartItems[existingIndex] = _cartItems[existingIndex].copyWith(
        quantity: _cartItems[existingIndex].quantity + item.quantity,
      );
    } else {
      _cartItems.add(item);
    }
    return true;
  }

  @override
  Future<bool> removeItem(String itemId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cartItems.removeWhere((item) => item.id == itemId);
    return true;
  }

  @override
  Future<bool> updateQuantity(String itemId, int quantity) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final index = _cartItems.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      if (quantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(quantity: quantity);
      }
    }
    return true;
  }
}
