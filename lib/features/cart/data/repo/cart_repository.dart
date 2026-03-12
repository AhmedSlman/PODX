import 'package:podx_flutter/core/error/failures.dart';
import 'package:podx_flutter/core/network/interfaces/api_result.dart';
import 'package:podx_flutter/features/cart/data/model/cart_model.dart';
import 'package:podx_flutter/features/cart/data/data_source/cart_local_data_source.dart';

class CartRepository {
  final CartLocalDataSource _localDataSource;

  CartRepository(this._localDataSource);

  Future<ApiResult<List<CartItemModel>>> getCartItems() async {
    try {
      final items = await _localDataSource.getCartItems();
      return ApiResult.success(items);
    } catch (e) {
      return ApiResult.failure(
        ServerFailure(message: 'Failed to load cart items'),
      );
    }
  }

  Future<ApiResult<bool>> addItem(CartItemModel item) async {
    try {
      final result = await _localDataSource.addItem(item);
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(
        ServerFailure(message: 'Failed to add item to cart'),
      );
    }
  }

  Future<ApiResult<bool>> removeItem(String itemId) async {
    try {
      final result = await _localDataSource.removeItem(itemId);
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(ServerFailure(message: 'Failed to remove item'));
    }
  }

  Future<ApiResult<bool>> updateQuantity(String itemId, int quantity) async {
    try {
      final result = await _localDataSource.updateQuantity(itemId, quantity);
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(
        ServerFailure(message: 'Failed to update quantity'),
      );
    }
  }
}
