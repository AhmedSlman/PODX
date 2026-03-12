import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/cart/cubit/cart_state.dart';
import 'package:podx_flutter/features/cart/data/model/cart_model.dart';
import 'package:podx_flutter/features/cart/data/repo/cart_repository.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository _repository;

  CartCubit(this._repository) : super(CartInitial());

  Future<void> fetchCartItems() async {
    emit(CartLoading());
    final result = await _repository.getCartItems();
    result.fold(
      onSuccess: (items) => emit(CartLoaded(items: items)),
      onFailure: (failure) => emit(CartError(failure.message)),
    );
  }

  Future<void> addItemToCart(CartItemModel item) async {
    // Optionally emit a loading state if needed for UI feedback
    final result = await _repository.addItem(item);
    result.fold(
      onSuccess: (_) {
        emit(CartItemAddedSuccess());
        fetchCartItems(); // Reload the cart
      },
      onFailure: (failure) => emit(CartError(failure.message)),
    );
  }

  Future<void> removeItem(String itemId) async {
    final currentState = state;
    if (currentState is CartLoaded) {
      final result = await _repository.removeItem(itemId);
      result.fold(
        onSuccess: (_) => fetchCartItems(),
        onFailure: (failure) => emit(
          CartError(failure.message),
        ), // Could use a specific error state
      );
    }
  }

  Future<void> updateQuantity(String itemId, int quantity) async {
    final currentState = state;
    if (currentState is CartLoaded) {
      final result = await _repository.updateQuantity(itemId, quantity);
      result.fold(
        onSuccess: (_) => fetchCartItems(),
        onFailure: (failure) => emit(CartError(failure.message)),
      );
    }
  }

  void applyCoupon(String couponCode) {
    final currentState = state;
    if (currentState is CartLoaded) {
      // In a real app, validate coupon via repository
      if (couponCode.isNotEmpty) {
        emit(currentState.copyWith(appliedCoupon: couponCode));
      } else {
        emit(currentState.copyWith(clearCoupon: true));
      }
    }
  }
}
