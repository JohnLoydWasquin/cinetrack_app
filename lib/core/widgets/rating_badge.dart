// lib/core/widgets/rating_badge.dart
//
// PURPOSE
// -------
// Small reusable "★ 7.8" pill. Takes a raw 0-10 TMDB vote average and
// formats it to one decimal. Color and size are configurable so the same
// widget works both on compact movie cards and the large details header.

import 'package:flutter/material.dart';

class RatingBadge extends StatelessWidget {
  final double rating; // 0.0 - 10.0
  final double iconSize;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const RatingBadge({
    super.key,
    required this.rating,
    this.iconSize = 14,
    this.fontSize = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  });

  Color _colorFor(double rating) {
    if (rating >= 7) return const Color(0xFF2ECC71); // green
    if (rating >= 5) return const Color(0xFFFFC107); // amber
    return const Color(0xFFE74C3C); // red
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorFor(rating);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: iconSize, color: color),
          const SizedBox(width: 3),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
