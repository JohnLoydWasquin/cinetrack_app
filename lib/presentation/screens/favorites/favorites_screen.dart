// lib/presentation/screens/favorites/favorites_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Favorites" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Favorites', icon: Icons.favorite_rounded);
  }
}
