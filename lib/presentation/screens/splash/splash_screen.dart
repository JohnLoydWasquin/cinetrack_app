// lib/presentation/screens/splash/splash_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Splash" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Splash', icon: Icons.movie_filter_rounded);
  }
}
