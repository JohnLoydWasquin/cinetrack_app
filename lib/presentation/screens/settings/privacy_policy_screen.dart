// lib/presentation/screens/settings/privacy_policy_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Privacy Policy" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Privacy Policy', icon: Icons.privacy_tip_rounded);
  }
}
