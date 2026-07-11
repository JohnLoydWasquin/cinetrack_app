// lib/presentation/screens/home/home_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Home" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Home', icon: Icons.home_rounded);
  }
}
