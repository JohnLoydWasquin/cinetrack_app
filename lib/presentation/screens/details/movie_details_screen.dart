// lib/presentation/screens/details/movie_details_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Movie Details" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class MovieDetailsScreen extends StatelessWidget {
  const MovieDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Movie Details', icon: Icons.info_outline_rounded);
  }
}
