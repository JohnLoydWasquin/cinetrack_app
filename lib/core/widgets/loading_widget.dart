// lib/core/widgets/loading_widget.dart
//
// PURPOSE
// -------
// Standard loading indicator used while a provider is fetching data.
// Tries to play a Lottie animation from assets/animations/loading.json;
// if that asset hasn't been added to the project yet (or fails to load
// for any reason), it falls back to a plain CircularProgressIndicator
// instead of crashing — so this widget is safe to use immediately, even
// before a designer/animation file is dropped in.

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingWidget extends StatelessWidget {
  final String? message;
  final double size;

  const LoadingWidget({
    super.key,
    this.message,
    this.size = 120,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: Lottie.asset(
              'assets/animations/loading.json',
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                );
              },
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: 12),
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ],
      ),
    );
  }
}
