// lib/presentation/screens/splash/splash_screen.dart
//
// PURPOSE
// -------
// First screen the app shows. Plays a short branded animation while, in
// parallel, it:
//   1. Checks whether onboarding has been seen before (SharedPreferences)
//   2. Checks whether a user is currently logged in (via AuthProvider)
// Then routes to exactly one of: Onboarding -> Login -> Home.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cinetrack/core/constants/storage_keys.dart';
import 'package:cinetrack/core/routes/app_routes.dart';
import 'package:cinetrack/core/theme/app_theme.dart';
import 'package:cinetrack/presentation/providers/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    // Run the auth check and a minimum splash duration in parallel, so the
    // logo animation never feels like it's flashing by too fast on a quick
    // local SharedPreferences read.
    final results = await Future.wait([
      context.read<AuthProvider>().checkAuthStatus(),
      Future.delayed(const Duration(milliseconds: 1600)),
      SharedPreferences.getInstance(),
    ]);

    if (!mounted) return;

    final prefs = results[2] as SharedPreferences;
    final hasSeenOnboarding =
        prefs.getBool(StorageKeys.hasSeenOnboarding) ?? false;
    final isAuthenticated =
        context.read<AuthProvider>().status == AuthStatus.authenticated;

    late final String nextRoute;
    if (!hasSeenOnboarding) {
      nextRoute = AppRoutes.onboarding;
    } else if (isAuthenticated) {
      nextRoute = AppRoutes.home;
    } else {
      nextRoute = AppRoutes.login;
    }

    Navigator.pushReplacementNamed(context, nextRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.movie_filter_rounded,
                size: 64,
                color: Colors.white,
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms)
                .scale(begin: const Offset(0.7, 0.7), curve: Curves.easeOutBack),
            const SizedBox(height: 20),
            const Text(
              'CineTrack',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
            const SizedBox(height: 8),
            Text(
              'Discover. Track. Watch.',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 14,
              ),
            ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
          ],
        ),
      ),
    );
  }
}
