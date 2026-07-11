// lib/presentation/screens/settings/about_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "About" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'About', icon: Icons.info_rounded);
  }
}
