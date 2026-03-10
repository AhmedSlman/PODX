import 'package:get_it/get_it.dart';
import 'package:podx_flutter/features/auth/cubit/auth_cubit.dart';
import 'package:podx_flutter/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:podx_flutter/features/auth/data/repo/auth_repo.dart';

final GetIt locator = GetIt.instance;

void setupAuthDI() {
  // Data Sources
  locator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  // Repositories
  locator.registerLazySingleton<AuthRepository>(
    () => AuthRepository(locator()),
  );

  // Cubits
  locator.registerFactory<AuthCubit>(() => AuthCubit(locator()));
}
