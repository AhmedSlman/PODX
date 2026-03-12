import 'package:get_it/get_it.dart';
import '../data/data_source/profile_remote_data_source.dart';
import '../data/repo/profile_repo.dart';
import '../cubit/profile_cubit.dart';

final sl = GetIt.instance;

void setupProfilePageDI() {
  if (!sl.isRegistered<ProfileRemoteDataSource>()) {
    sl.registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(),
    );
  }

  if (!sl.isRegistered<ProfileRepository>()) {
    sl.registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(sl()),
    );
  }

  if (!sl.isRegistered<ProfileCubit>()) {
    sl.registerFactory(() => ProfileCubit(sl()));
  }
}
