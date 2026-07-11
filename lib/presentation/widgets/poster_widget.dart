// lib/presentation/widgets/poster_widget.dart
//
// PURPOSE
// -------
// The single widget responsible for rendering a movie poster image:
// cached network loading, shimmer while loading, a graceful fallback
// icon if there's no poster_path or the image fails, and an optional
// Hero tag so navigating into MovieDetailsScreen animates the poster
// growing from the card into the details header.

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

import 'package:cinetrack/core/theme/app_theme.dart';
import 'package:cinetrack/core/utils/image_helper.dart';

class PosterWidget extends StatelessWidget {
  final String? posterPath;
  final double width;
  final double height;
  final String? heroTag;
  final double borderRadius;

  const PosterWidget({
    super.key,
    required this.posterPath,
    this.width = 130,
    this.height = 190,
    this.heroTag,
    this.borderRadius = AppTheme.cardRadius,
  });

  @override
  Widget build(BuildContext context) {
    Widget image;

    if (!ImageHelper.hasImage(posterPath)) {
      image = _fallback(context);
    } else {
      image = CachedNetworkImage(
        imageUrl: ImageHelper.poster(posterPath),
        width: width,
        height: height,
        fit: BoxFit.cover,
        placeholder: (context, url) => Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(color: Colors.white, width: width, height: height),
        ),
        errorWidget: (context, url, error) => _fallback(context),
      );
    }

    final clipped = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: image,
    );

    return heroTag != null ? Hero(tag: heroTag!, child: clipped) : clipped;
  }

  Widget _fallback(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
      child: Icon(
        Icons.movie_creation_outlined,
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
        size: width * 0.35,
      ),
    );
  }
}
