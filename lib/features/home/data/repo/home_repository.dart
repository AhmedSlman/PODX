import 'package:podx_flutter/core/network/interfaces/api_result.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';

abstract class HomeRepository {
  Future<ApiResult<HomeDataModel>> getHomeData();
}
