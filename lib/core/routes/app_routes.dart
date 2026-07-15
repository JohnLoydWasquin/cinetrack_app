// lib/core/routes/app_routes.dart
//
// PURPOSE
// -------
// Centralizes every route *name* as a constant string. Never hardcode a
// route string like '/home' inline elsewhere — always reference
// AppRoutes.home so a typo becomes a compile-time error, not a runtime bug.

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';

  static const String home = '/home';
  static const String search = '/search';
  static const String movieDetails = '/movie-details';
  static const String watchlist = '/watchlist';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String about = '/about';
  static const String privacyPolicy = '/privacy-policy';
  static const String plans = '/plans';
}
