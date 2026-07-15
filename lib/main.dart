import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:cinetrack/core/constants/supabase_constants.dart';
import 'package:cinetrack/app.dart';
import 'package:cinetrack/presentation/providers/theme_provider.dart';
import 'package:cinetrack/presentation/providers/auth_provider.dart';
import 'package:cinetrack/presentation/providers/movie_provider.dart';
import 'package:cinetrack/presentation/providers/watchlist_provider.dart';
import 'package:cinetrack/presentation/providers/favorites_provider.dart';
import 'package:cinetrack/presentation/providers/search_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  await Supabase.initialize(
    url: SupabaseConstants.url,
    publishableKey: SupabaseConstants.anonKey,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MovieProvider()),
        ChangeNotifierProvider(create: (_) => WatchlistProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => SearchProvider()),
      ],
      child: const CineTrackApp(),
    ),
  );
}
