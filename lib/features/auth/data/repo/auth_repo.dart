import 'package:dartz/dartz.dart';
import 'package:podx_flutter/core/error/failures.dart';
import 'package:podx_flutter/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:podx_flutter/features/auth/data/model/user_model.dart';
import 'package:podx_flutter/core/cache/cache_helper.dart';

class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepository(this._remoteDataSource);

  Future<Either<Failure, UserModel>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await _remoteDataSource.login(email, password);
      final user = UserModel.fromJson(response);

      // Save token locally
      await CacheHelper.saveString('token', response['token']);

      return Right(user);
    } catch (e) {
      return Left(ServerFailure(statusCode: 100, message: e.toString()));
    }
  }

  Future<Either<Failure, UserModel>> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final response = await _remoteDataSource.register(name, email, password);
      final user = UserModel.fromJson(response);

      // Save token locally
      await CacheHelper.saveString('token', response['token']);

      return Right(user);
    } catch (e) {
      return Left(ServerFailure(statusCode: 100, message: e.toString()));
    }
  }
}
