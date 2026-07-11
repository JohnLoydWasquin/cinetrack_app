// lib/app.dart
//
// PURPOSE
// -------
// Root widget of CineTrack. Wraps MaterialApp, hooks up:
//   - light/dark ThemeData from AppTheme
//   - live theme switching via ThemeProvider (Consumer)
//   - centralized routing via AppRouter.generateRoute
//
// main.dart is responsible for bootstrapping (loading .env, wrapping this
// widget in the Provider tree) — this file only cares about presentation.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:cinetrack/core/theme/app_theme.dart';
import 'package:cinetrack/core/routes/app_routes.dart';
import 'package:cinetrack/core/routes/app_router.dart';
import 'package:cinetrack/presentation/providers/theme_provider.dart';

class CineTrackApp extends StatelessWidget {
  const CineTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          title: 'CineTrack',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeProvider.themeMode,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRouter.generateRoute,
        );
      },
    );
  }
}
