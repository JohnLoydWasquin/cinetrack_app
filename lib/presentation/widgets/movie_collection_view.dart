import 'package:flutter/material.dart';

import 'package:cinetrack/core/routes/app_routes.dart';
import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/core/widgets/app_error_widget.dart';
import 'package:cinetrack/core/widgets/empty_state_widget.dart';
import 'package:cinetrack/core/widgets/loading_widget.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/presentation/widgets/movie_card.dart';

/// Shared responsive grid and state handling for personal movie collections.
class MovieCollectionView extends StatelessWidget {
  final String title;
  final String emptyTitle;
  final String emptySubtitle;
  final IconData emptyIcon;
  final IconData removeIcon;
  final String removeTooltip;
  final List<MovieEntity> movies;
  final LoadStatus status;
  final String? errorMessage;
  final Future<void> Function() onRefresh;
  final ValueChanged<MovieEntity> onRemove;

  const MovieCollectionView({
    super.key,
    required this.title,
    required this.emptyTitle,
    required this.emptySubtitle,
    required this.emptyIcon,
    required this.removeIcon,
    required this.removeTooltip,
    required this.movies,
    required this.status,
    required this.onRefresh,
    required this.onRemove,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(title),
      ),
      body: switch (status) {
        LoadStatus.initial || LoadStatus.loading =>
          LoadingWidget(message: 'Loading $title...'),
        LoadStatus.error => AppErrorWidget(
            message: errorMessage ?? 'Could not load your $title.',
            onRetry: onRefresh,
          ),
        LoadStatus.loaded when movies.isEmpty => EmptyStateWidget(
            icon: emptyIcon,
            title: emptyTitle,
            subtitle: emptySubtitle,
            actionLabel: 'Browse movies',
            onAction: () => Navigator.pushNamed(context, AppRoutes.search),
          ),
        LoadStatus.loaded => _CollectionGrid(
            movies: movies,
            onRefresh: onRefresh,
            removeIcon: removeIcon,
            removeTooltip: removeTooltip,
            onRemove: onRemove,
          ),
      },
    );
  }
}

class _CollectionGrid extends StatelessWidget {
  final List<MovieEntity> movies;
  final Future<void> Function() onRefresh;
  final IconData removeIcon;
  final String removeTooltip;
  final ValueChanged<MovieEntity> onRemove;

  const _CollectionGrid({
    required this.movies,
    required this.onRefresh,
    required this.removeIcon,
    required this.removeTooltip,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const horizontalPadding = 20.0;
        const spacing = 14.0;
        final columns = constraints.maxWidth >= 700 ? 4 : 2;
        final cardWidth =
            (constraints.maxWidth - (horizontalPadding * 2) - spacing * (columns - 1)) /
                columns;
        final posterHeight = cardWidth * 1.45;

        return RefreshIndicator(
          onRefresh: onRefresh,
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            physics: const AlwaysScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 20,
              crossAxisSpacing: spacing,
              mainAxisExtent: posterHeight + 56,
            ),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return MovieCard(
                movie: movie,
                width: cardWidth,
                height: posterHeight,
                topActionIcon: removeIcon,
                topActionTooltip: removeTooltip,
                onTopAction: onRemove,
              );
            },
          ),
        );
      },
    );
  }
}
