import 'package:multivendorsapp/core/di/di.dart';
import '../datasources/location_datasource.dart';
import '../repositories/location_repository.dart';
import '../../presentation/cubits/location_cubit.dart';

/// Location feature dependency injection
class LocationDi {
  static void register() {
    // Data Source
    getIt.registerLazySingleton<LocationDataSource>(
      () => LocationDataSourceImpl(),
    );

    // Repository
    getIt.registerLazySingleton<LocationRepository>(
      () => LocationRepository(dataSource: getIt<LocationDataSource>()),
    );

    // Cubit
    getIt.registerFactory<LocationCubit>(
      () => LocationCubit(repository: getIt<LocationRepository>()),
    );
  }
}
