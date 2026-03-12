import 'package:get_it/get_it.dart';
import '../cubit/designs_cubit.dart';
import '../data/data_source/designs_data_source.dart';
import '../data/repo/designs_repository.dart';

final sl = GetIt.instance;

void initDesignsDI() {
  // Cubit
  sl.registerFactory(() => DesignsCubit(repository: sl()));

  // Repository
  sl.registerLazySingleton<DesignsRepository>(
    () => DesignsRepository(dataSource: sl()),
  );

  // Data Source
  sl.registerLazySingleton<DesignsDataSource>(
    () => DesignsRemoteDataSourceImpl(),
  );
}
