// lib/presentation/screens/auth/register_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Register" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Register', icon: Icons.person_add_alt_1_rounded);
  }
}
