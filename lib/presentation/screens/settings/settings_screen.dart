// lib/presentation/screens/settings/settings_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Settings" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Settings', icon: Icons.settings_rounded);
  }
}
