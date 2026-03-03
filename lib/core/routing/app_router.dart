import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multivendorsapp/core/constants/durations.dart';
import 'package:multivendorsapp/core/routing/routes.dart';
import 'package:multivendorsapp/core/utils/logger.dart';
import 'package:multivendorsapp/features/onbarding/presentation/start_page.dart';
import 'package:multivendorsapp/features/onbarding/presentation/splash_page.dart';
import 'package:multivendorsapp/features/location/presentation/pages/start_select_location_page.dart';
import 'package:multivendorsapp/features/location/presentation/pages/selecet_address_from_map_page.dart';
import 'package:multivendorsapp/features/location/presentation/cubits/location_cubit.dart';
import 'package:multivendorsapp/core/di/di.dart';

import 'package:multivendorsapp/features/navigation/presentation/widgets/floating_navigation_bar.dart';

/// ─────────────────────────────────────────────────────────────
/// Centralised route generator.
///
/// Feed this to [MaterialApp.onGenerateRoute].
/// ─────────────────────────────────────────────────────────────
class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    AppLogger.navigation('→ ${settings.name} | args: ${settings.arguments}');

    switch (settings.name) {
      // ── Splash ──
      case Routes.splash:
        return _page(const SplashPage(), settings);

      // ── Onboarding ──
      case Routes.onboarding:
        return _page(const StartPage(), settings);

      // ── Home ──
      case Routes.home:
        return _page(const FloatingNavigationBar(), settings);

      // ── Location ──
      case Routes.location:
        return _page(
          BlocProvider(
            create: (_) => getIt<LocationCubit>(),
            child: const StartSelectLocationPage(),
          ),
          settings,
        );

      case Routes.selectAddress:
        return _page(
          BlocProvider(
            create: (_) => getIt<LocationCubit>(),
            child: const SelectAddressFromMapPage(),
          ),
          settings,
        );

      default:
        return _page(_UnknownRoutePage(settings.name), settings);
    }
  }

  /// Standard [MaterialPageRoute].
  static MaterialPageRoute<T> _page<T>(Widget page, RouteSettings settings) {
    return MaterialPageRoute<T>(builder: (_) => page, settings: settings);
  }

  /// Slide‑from‑right transition.
  static PageRouteBuilder<T> slideRoute<T>(
    Widget page,
    RouteSettings settings,
  ) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: AppDurations.pageTransition,
      reverseTransitionDuration: AppDurations.pageTransition,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return SlideTransition(
          position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: child,
        );
      },
    );
  }
}

/// Fallback page for unregistered routes.
class _UnknownRoutePage extends StatelessWidget {
  final String? routeName;
  const _UnknownRoutePage(this.routeName);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page Not Found')),
      body: Center(
        child: Text(
          'No route defined for: $routeName',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
