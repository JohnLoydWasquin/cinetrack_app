// lib/presentation/screens/onboarding/onboarding_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Onboarding" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Onboarding', icon: Icons.explore_rounded);
  }
}
