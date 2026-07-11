// lib/main.dart
//
// PURPOSE
// -------
// Application entry point. Responsible for one-time bootstrapping that
// must complete BEFORE the widget tree is built:
//   1. Ensure Flutter bindings are initialized (needed for async work
//      before runApp).
//   2. Load environment variables from .env (so ApiConstants can read
//      the TMDB API key).
//   3. Register every top-level provider (state container) the app needs.
//
// As auth/movie/search/watchlist/favorites providers are built in later
// steps, add them to the `providers` list below — nothing else in this
// file needs to change.

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'package:cinetrack/app.dart';
import 'package:cinetrack/presentation/providers/theme_provider.dart';
import 'package:cinetrack/presentation/providers/auth_provider.dart';
import 'package:cinetrack/presentation/providers/movie_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load TMDB_API_KEY / TMDB_BASE_URL / TMDB_IMAGE_BASE_URL from .env.
  // See README.md for how to create your .env from .env.example.
  await dotenv.load(fileName: '.env');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MovieProvider()),
        // Added in later steps:
        // ChangeNotifierProvider(create: (_) => SearchProvider()),
        // ChangeNotifierProvider(create: (_) => WatchlistProvider()),
        // ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: const CineTrackApp(),
    ),
  );
}
