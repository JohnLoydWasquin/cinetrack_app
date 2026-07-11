// lib/core/routes/app_router.dart
//
// PURPOSE
// -------
// Single onGenerateRoute function used by MaterialApp. Keeping all route
// wiring in one file (instead of scattering Navigator.push calls with
// inline widget builders) makes it trivial to see every screen the app
// has, and to add route guards (e.g. auth checks) later in one place.

import 'package:flutter/material.dart';

import 'package:cinetrack/core/routes/app_routes.dart';

import 'package:cinetrack/presentation/screens/main_navigation_shell.dart';
import 'package:cinetrack/presentation/screens/splash/splash_screen.dart';
import 'package:cinetrack/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:cinetrack/presentation/screens/auth/login_screen.dart';
import 'package:cinetrack/presentation/screens/auth/register_screen.dart';
import 'package:cinetrack/presentation/screens/search/search_screen.dart';
import 'package:cinetrack/presentation/screens/details/movie_details_screen.dart';
import 'package:cinetrack/presentation/screens/settings/settings_screen.dart';
import 'package:cinetrack/presentation/screens/settings/about_screen.dart';
import 'package:cinetrack/presentation/screens/settings/privacy_policy_screen.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _fade(const SplashScreen());

      case AppRoutes.onboarding:
        return _slide(const OnboardingScreen());

      case AppRoutes.login:
        return _slide(const LoginScreen());

      case AppRoutes.register:
        return _slide(const RegisterScreen());

      case AppRoutes.home:
        return _fade(const MainNavigationShell());

      case AppRoutes.search:
        // Pushed as a standalone screen (e.g. from Home's search icon),
        // separate from the Search tab inside MainNavigationShell.
        return _slide(const SearchScreen());

      case AppRoutes.movieDetails:
        // Expects an `int` movieId passed as arguments.
        // Example: Navigator.pushNamed(context, AppRoutes.movieDetails, arguments: movie.id);
        return _slide(const MovieDetailsScreen());

      case AppRoutes.settings:
        return _slide(const SettingsScreen());

      case AppRoutes.about:
        return _slide(const AboutScreen());

      case AppRoutes.privacyPolicy:
        return _slide(const PrivacyPolicyScreen());

      default:
        return _fade(
          Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }

  // ---------------------------------------------------------------------
  // Transition helpers
  // ---------------------------------------------------------------------
  static Route<dynamic> _fade(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, animation, __) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static Route<dynamic> _slide(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, animation, __) => page,
      transitionsBuilder: (_, animation, __, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end)
            .chain(CurveTween(curve: Curves.easeInOutCubic));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
