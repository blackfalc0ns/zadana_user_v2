import 'package:multivendorsapp/core/di/di.dart';
import 'package:multivendorsapp/core/localization/locale_cubit.dart';
import 'package:multivendorsapp/core/theme/theme_cubit.dart';

/// ─────────────────────────────────────────────────────────────
/// Registers localization & theme cubits in GetIt.
/// ─────────────────────────────────────────────────────────────
class LocalizationModule {
  LocalizationModule._();

  static void register() {
    getIt.registerLazySingleton<LocaleCubit>(() => LocaleCubit());
    getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
  }
}
