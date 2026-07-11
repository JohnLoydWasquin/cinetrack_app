// lib/core/widgets/placeholder_screen.dart
//
// PURPOSE
// -------
// Temporary stand-in for screens that haven't been fully built yet.
// Every route in AppRouter resolves to a real screen file (so the app
// compiles and is navigable right now); as each module is built in a
// later step, its screen file is swapped for the real implementation
// and this widget is simply no longer imported there.

import 'package:flutter/material.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  final IconData icon;

  const PlaceholderScreen({
    super.key,
    required this.title,
    this.icon = Icons.construction_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              '$title screen coming soon',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
