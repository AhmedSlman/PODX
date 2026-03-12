import '../../../auth/data/model/user_model.dart';
import '../data_source/profile_remote_data_source.dart';
import '../../../../core/network/interfaces/api_result.dart';
import '../../../../core/error/failures.dart';

abstract class ProfileRepository {
  Future<ApiResult<UserModel>> getUserProfile();
  Future<ApiResult<void>> logout();
}

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remoteDataSource;

  ProfileRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResult<UserModel>> getUserProfile() async {
    try {
      final user = await _remoteDataSource.getUserProfile();
      return ApiResult.success(user);
    } catch (error) {
      // In a real app, ErrorHandler would be used here.
      return ApiResult.failure(ServerFailure(message: error.toString()));
    }
  }

  @override
  Future<ApiResult<void>> logout() async {
    try {
      await _remoteDataSource.logout();
      return ApiResult.success(null);
    } catch (error) {
      return ApiResult.failure(ServerFailure(message: error.toString()));
    }
  }
}
