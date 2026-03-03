import 'package:get_it/get_it.dart';
import 'package:multivendorsapp/core/di/modules/network_module.dart';
import 'package:multivendorsapp/core/di/modules/storage_module.dart';
import 'package:multivendorsapp/core/di/modules/localization_module.dart';
// MIGRATION_TODO: uncomment when auth feature is migrated
// import 'package:multivendorsapp/features/auth/data/di/auth_di.dart';
import 'package:multivendorsapp/features/location/data/di/location_di.dart';

/// ─────────────────────────────────────────────────────────────
/// Global GetIt instance — ONE single instance for the whole app.
///
/// Call [configureDependencies()] in AppInitializer.
/// Features register their own deps via feature‑level DI files.
/// ─────────────────────────────────────────────────────────────
final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // ── Core modules ──
  NetworkModule.register();
  StorageModule.register();
  LocalizationModule.register();

  // ── Feature DI ──
  // MIGRATION_TODO: uncomment when auth feature is migrated
  // AuthDi.register();
  LocationDi.register();
}
