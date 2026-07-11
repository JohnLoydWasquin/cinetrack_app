// lib/presentation/screens/profile/profile_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Profile" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Profile', icon: Icons.person_rounded);
  }
}
