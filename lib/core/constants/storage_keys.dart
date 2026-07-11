// lib/core/constants/storage_keys.dart
//
// PURPOSE
// -------
// Every SharedPreferences key used anywhere in the app, in one place.
// Prevents typo bugs like 'has_seen_onboarding' vs 'hasSeenOnboarding'
// existing in two different files.

class StorageKeys {
  StorageKeys._();

  static const String isDarkMode = 'is_dark_mode';
  static const String hasSeenOnboarding = 'has_seen_onboarding';
  static const String registeredUsers = 'registered_users';
  static const String currentUserEmail = 'current_user_email';
  static const String favoriteMovieIds = 'favorite_movie_ids';
  static const String watchlistMovieIds = 'watchlist_movie_ids';
  static const String recentSearches = 'recent_searches';
}
