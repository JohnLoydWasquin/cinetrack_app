// lib/core/widgets/shimmer_card.dart
//
// PURPOSE
// -------
// Skeleton-loading placeholder shaped like a MovieCard (poster rectangle +
// two text lines). Drop a row/grid of these in while MovieProvider is
// fetching, so the layout doesn't jump once real cards pop in.

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cinetrack/core/theme/app_theme.dart';

class ShimmerCard extends StatelessWidget {
  final double width;
  final double height;

  const ShimmerCard({
    super.key,
    this.width = 130,
    this.height = 220,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor = isDark ? Colors.grey.shade800 : Colors.grey.shade300;
    final highlightColor = isDark ? Colors.grey.shade700 : Colors.grey.shade100;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              ),
            ),
            const SizedBox(height: 8),
            Container(width: width * 0.8, height: 12, color: Colors.white),
            const SizedBox(height: 6),
            Container(width: width * 0.5, height: 10, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
