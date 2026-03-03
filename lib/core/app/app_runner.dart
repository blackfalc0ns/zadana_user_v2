import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:multivendorsapp/core/di/di.dart';
import 'package:multivendorsapp/core/localization/locale_cubit.dart';
import 'package:multivendorsapp/core/localization/supported_locales.dart';
import 'package:multivendorsapp/core/theme/theme_cubit.dart';
import 'package:multivendorsapp/core/theme/app_theme.dart';
import 'package:multivendorsapp/core/routing/app_router.dart';
import 'package:multivendorsapp/core/routing/routes.dart';
import 'package:multivendorsapp/core/routing/navigation_service.dart';
import 'package:multivendorsapp/core/widgets/app_snackbar.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

/// ─────────────────────────────────────────────────────────────
/// Root widget — wires BlocProviders, Theme, Locale, and Router.
///
/// Call this from your main.dart:
///   void main() async {
///     await AppInitializer.init(env: Environment.dev);
///     runApp(const AppRunner());
///   }
/// ─────────────────────────────────────────────────────────────
class AppRunner extends StatelessWidget {
  const AppRunner({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocaleCubit>.value(value: getIt<LocaleCubit>()),
        BlocProvider<ThemeCubit>.value(value: getIt<ThemeCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return BlocBuilder<LocaleCubit, LocaleState>(
            builder: (context, localeState) {
              return MaterialApp(
                title: 'Zadana',
                debugShowCheckedModeBanner: false,

                // ── Theme ──
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: themeState.mode,

                // ── Locale ──
                locale: localeState.locale,
                supportedLocales: SupportedLocales.all,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],

                // ── Navigation ──
                navigatorKey: NavigationService.navigatorKey,
                scaffoldMessengerKey: AppSnackbar.messengerKey,
                initialRoute: Routes.splash,
                onGenerateRoute: AppRouter.onGenerateRoute,
              );
            },
          );
        },
      ),
    );
  }
}
