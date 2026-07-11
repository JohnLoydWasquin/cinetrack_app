// lib/presentation/screens/auth/login_screen.dart
//
// PURPOSE
// -------
// Placeholder for the "Login" screen. Wired into AppRouter now so
// navigation works end-to-end; real UI/logic lands in a later build step.

import 'package:flutter/material.dart';
import 'package:cinetrack/core/widgets/placeholder_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Login', icon: Icons.login_rounded);
  }
}
