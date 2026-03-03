import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:multivendorsapp/core/di/di.dart';
import 'package:multivendorsapp/core/network/dio_client.dart';
import 'package:multivendorsapp/core/network/network_info.dart';

/// ─────────────────────────────────────────────────────────────
/// Registers network‑related singletons in GetIt.
/// ─────────────────────────────────────────────────────────────
class NetworkModule {
  NetworkModule._();

  static void register() {
    // Dio client
    getIt.registerLazySingleton<Dio>(() => DioClient.instance);

    // Connectivity
    getIt.registerLazySingleton<Connectivity>(() => Connectivity());

    // Network info
    getIt.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(getIt<Connectivity>()),
    );
  }
}
