// lib/presentation/widgets/movie_rail.dart
//
// PURPOSE
// -------
// One reusable "section" widget: a title, and a horizontally-scrolling
// row of movies — handling loading (shimmer), error (retry), and empty
// states internally. Home screen uses this 4 times (Trending, Popular,
// Upcoming, Top Rated) instead of duplicating the same ListView.builder
// + shimmer + error logic four separate times.

import 'package:flutter/material.dart';

import 'package:cinetrack/core/widgets/shimmer_card.dart';
import 'package:cinetrack/core/widgets/app_error_widget.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/presentation/providers/movie_provider.dart';
import 'package:cinetrack/presentation/widgets/movie_card.dart';

class MovieRail extends StatelessWidget {
  final String title;
  final List<MovieEntity> movies;
  final LoadStatus status;
  final String? errorMessage;
  final VoidCallback onRetry;

  const MovieRail({
    super.key,
    required this.title,
    required this.movies,
    required this.status,
    required this.onRetry,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 240,
          child: _buildContent(context),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    switch (status) {
      case LoadStatus.initial:
      case LoadStatus.loading:
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: 4,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (_, __) => const ShimmerCard(),
        );

      case LoadStatus.error:
        return AppErrorWidget(
          message: errorMessage ?? 'Failed to load $title.',
          onRetry: onRetry,
        );

      case LoadStatus.loaded:
        if (movies.isEmpty) {
          return Center(
            child: Text(
              'Nothing here right now.',
              style: TextStyle(color: Theme.of(context).hintColor),
            ),
          );
        }
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: movies.length,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (context, index) => MovieCard(movie: movies[index]),
        );
    }
  }
}
