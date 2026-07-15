// lib/core/constants/supabase_constants.dart
//
// PURPOSE
// -------
// Central place for Supabase configuration: the project URL/anon key
// (read from .env, never hardcoded) and table name constants so a typo
// in 'watchlist' vs 'watch_list' can't silently exist in two files.

import 'package:flutter_dotenv/flutter_dotenv.dart';

class SupabaseConstants {
  SupabaseConstants._();

  static String get url => dotenv.env['SUPABASE_URL'] ?? '';
  static String get anonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  static const String watchlistTable = 'watchlist';
  static const String favoritesTable = 'favorites';
}
