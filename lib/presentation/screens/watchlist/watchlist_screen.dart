// lib/presentation/screens/watchlist/watchlist_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Watchlist" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Watchlist', icon: Icons.bookmark_rounded);
  }
}
