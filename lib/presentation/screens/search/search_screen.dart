// lib/presentation/screens/search/search_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Search" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Search', icon: Icons.search_rounded);
  }
}
