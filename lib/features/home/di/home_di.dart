import 'package:podx_flutter/core/locator/service_locator.dart';
import 'package:podx_flutter/features/home/cubit/home_cubit.dart';
import 'package:podx_flutter/features/home/data/repo/home_repository.dart';
import 'package:podx_flutter/features/home/data/repo/home_repository_impl.dart';

class HomeDI {
  static void init() {
    // Repositories
    sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl());

    // Cubits
    sl.registerFactory<HomeCubit>(() => HomeCubit(sl<HomeRepository>()));
  }
}
