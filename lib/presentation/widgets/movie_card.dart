// lib/presentation/widgets/movie_card.dart
//
// PURPOSE
// -------
// THE reusable movie card. Used in home screen rails, search results grid,
// watchlist grid, and favorites grid — one widget, one look, everywhere.
// Tapping it navigates to MovieDetailsScreen with a matching Hero
// animation on the poster. The favorite toggle is optional (search
// results may not want it front-and-center; watchlist/favorites will).

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:cinetrack/core/routes/app_routes.dart';
import 'package:cinetrack/core/widgets/rating_badge.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/presentation/widgets/poster_widget.dart';

class MovieCard extends StatelessWidget {
  final MovieEntity movie;
  final double width;
  final double height;
  final bool isFavorite;
  final ValueChanged<MovieEntity>? onFavoriteToggle;
  final IconData? topActionIcon;
  final String? topActionTooltip;
  final ValueChanged<MovieEntity>? onTopAction;

  const MovieCard({
    super.key,
    required this.movie,
    this.width = 130,
    this.height = 190,
    this.isFavorite = false,
    this.onFavoriteToggle,
    this.topActionIcon,
    this.topActionTooltip,
    this.onTopAction,
  });

  @override
  Widget build(BuildContext context) {
    final heroTag = 'movie-poster-${movie.id}';

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.movieDetails,
          arguments: movie.id,
        );
      },
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                PosterWidget(
                  posterPath: movie.posterPath,
                  width: width,
                  height: height,
                  heroTag: heroTag,
                ),
                Positioned(
                  left: 6,
                  bottom: 6,
                  child: RatingBadge(rating: movie.voteAverage),
                ),
                if (onTopAction != null && topActionIcon != null)
                  Positioned(
                    right: 4,
                    top: 4,
                    child: _TopActionButton(
                      icon: topActionIcon!,
                      tooltip: topActionTooltip,
                      onTap: () => onTopAction!(movie),
                    ),
                  )
                else if (onFavoriteToggle != null)
                  Positioned(
                    right: 4,
                    top: 4,
                    child: _FavoriteButton(
                      isFavorite: isFavorite,
                      onTap: () => onFavoriteToggle!(movie),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              movie.releaseYear,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).hintColor,
                  ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 250.ms).slideY(begin: 0.08, end: 0);
  }
}

class _TopActionButton extends StatelessWidget {
  final IconData icon;
  final String? tooltip;
  final VoidCallback onTap;

  const _TopActionButton({
    required this.icon,
    required this.onTap,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final button = GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: const BoxDecoration(
          color: Colors.black45,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}

class _FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const _FavoriteButton({required this.isFavorite, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: const BoxDecoration(
          color: Colors.black45,
          shape: BoxShape.circle,
        ),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: isFavorite ? Colors.redAccent : Colors.white,
          size: 18,
        ),
      ),
    );
  }
}
