import 'package:podx_flutter/core/error/failures.dart';
import 'package:podx_flutter/core/network/interfaces/api_result.dart';
import '../data_source/designs_data_source.dart';
import '../model/design_model.dart';
import '../model/design_category_model.dart';

class DesignsRepository {
  final DesignsDataSource dataSource;

  DesignsRepository({required this.dataSource});

  Future<ApiResult<List<DesignCategoryModel>>> getCategories() async {
    try {
      final categories = await dataSource.getCategories();
      return ApiResult.success(categories);
    } catch (e) {
      return ApiResult.failure(ServerFailure(message: e.toString()));
    }
  }

  Future<ApiResult<List<DesignModel>>> getDesigns({
    String? categoryId,
    String? searchQuery,
  }) async {
    try {
      final designs = await dataSource.getDesigns(
        categoryId: categoryId,
        searchQuery: searchQuery,
      );
      return ApiResult.success(designs);
    } catch (e) {
      return ApiResult.failure(ServerFailure(message: e.toString()));
    }
  }
}
