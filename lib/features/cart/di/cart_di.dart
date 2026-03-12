import 'package:get_it/get_it.dart';
import 'package:podx_flutter/features/cart/cubit/cart_cubit.dart';
import 'package:podx_flutter/features/cart/data/data_source/cart_local_data_source.dart';
import 'package:podx_flutter/features/cart/data/repo/cart_repository.dart';

final sl = GetIt.instance;

void setupCartDI() {
  if (!sl.isRegistered<CartLocalDataSource>()) {
    sl.registerLazySingleton<CartLocalDataSource>(
      () => CartLocalDataSourceImpl(),
    );
  }

  if (!sl.isRegistered<CartRepository>()) {
    sl.registerLazySingleton<CartRepository>(() => CartRepository(sl()));
  }

  if (!sl.isRegistered<CartCubit>()) {
    sl.registerFactory<CartCubit>(() => CartCubit(sl()));
  }
}
