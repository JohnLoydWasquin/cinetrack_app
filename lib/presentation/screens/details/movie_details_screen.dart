// lib/presentation/screens/details/movie_details_screen.dart
//
// PURPOSE
// -------
// Full Movie Details screen: collapsing backdrop header with Hero poster,
// rating/genres/runtime, overview, cast row, similar movies rail, and a
// "Play Trailer" button that opens an embedded in-app YouTube modal.
// Data is owned by a screen-scoped MovieDetailsProvider (created here,
// not app-wide, since it's tied to one movieId).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:cinetrack/core/theme/app_theme.dart';
import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/core/utils/image_helper.dart';
import 'package:cinetrack/core/widgets/loading_widget.dart';
import 'package:cinetrack/core/widgets/app_error_widget.dart';
import 'package:cinetrack/core/widgets/genre_chip.dart';
import 'package:cinetrack/core/widgets/rating_badge.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/presentation/providers/movie_details_provider.dart';
import 'package:cinetrack/presentation/providers/favorites_provider.dart';
import 'package:cinetrack/presentation/providers/watchlist_provider.dart';
import 'package:cinetrack/presentation/widgets/movie_rail.dart';
import 'package:cinetrack/presentation/widgets/poster_widget.dart';
import 'package:cinetrack/presentation/widgets/trailer_player_dialog.dart';

class MovieDetailsScreen extends StatelessWidget {
  final int movieId;

  const MovieDetailsScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MovieDetailsProvider(movieId: movieId)..loadAll(),
      child: const _MovieDetailsView(),
    );
  }
}

class _MovieDetailsView extends StatelessWidget {
  const _MovieDetailsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MovieDetailsProvider>(
        builder: (context, provider, _) {
          switch (provider.detailsStatus) {
            case LoadStatus.initial:
            case LoadStatus.loading:
              return const SafeArea(child: LoadingWidget());
            case LoadStatus.error:
              return SafeArea(
                child: Column(
                  children: [
                    const _BackBar(),
                    Expanded(
                      child: AppErrorWidget(
                        message: provider.detailsError ??
                            'Failed to load movie details.',
                        onRetry: provider.retryDetails,
                      ),
                    ),
                  ],
                ),
              );
            case LoadStatus.loaded:
              return _MovieDetailsContent(movie: provider.movie!);
          }
        },
      ),
    );
  }
}

class _BackBar extends StatelessWidget {
  const _BackBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, top: 4),
      child: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => Navigator.of(context).pop(),
      ),
    );
  }
}

class _MovieDetailsContent extends StatelessWidget {
  final MovieEntity movie;

  const _MovieDetailsContent({required this.movie});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MovieDetailsProvider>();
    final heroTag = 'movie-poster-${movie.id}';

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 260,
          pinned: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            style: IconButton.styleFrom(
              backgroundColor: Colors.black45,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: ImageHelper.hasImage(movie.backdropPath)
                ? Image.network(
                    ImageHelper.backdrop(movie.backdropPath),
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                    ),
                  )
                : Container(
                    color:
                        Theme.of(context).colorScheme.surfaceContainerHighest,
                  ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Poster + title/meta row. Keep this below the app bar instead
                // of translating the poster into the backdrop; the translated
                // layout can paint over the header and nearby content on
                // narrow web/mobile viewports.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PosterWidget(
                      posterPath: movie.posterPath,
                      width: 110,
                      height: 160,
                      heroTag: heroTag,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${movie.releaseYear} • ${movie.formattedRuntime}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 8),
                            RatingBadge(rating: movie.voteAverage),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Genres
                if (movie.genres != null && movie.genres!.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: movie.genres!
                        .map((g) => GenreChip(label: g.name))
                        .toList(),
                  ),
                const SizedBox(height: 20),

                // Action buttons row: trailer + watchlist + favorite
                Row(
                  children: [
                    if (provider.hasTrailer)
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => TrailerPlayerDialog.show(
                            context,
                            youtubeKey: provider.trailerKey!,
                            movieTitle: movie.title,
                          ),
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text('Play Trailer'),
                        ),
                      ),
                    if (provider.hasTrailer) const SizedBox(width: 12),
                    Consumer<WatchlistProvider>(
                      builder: (context, watchlist, _) {
                        final saved = watchlist.isInWatchlist(movie.id);
                        return IconButton.filledTonal(
                          onPressed: () => watchlist.toggle(movie),
                          icon: Icon(
                            saved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    Consumer<FavoritesProvider>(
                      builder: (context, favorites, _) {
                        final saved = favorites.isFavorite(movie.id);
                        return IconButton.filledTonal(
                          onPressed: () => favorites.toggle(movie),
                          icon: Icon(
                            saved
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Overview
                Text(
                  'Overview',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  movie.overview.isNotEmpty
                      ? movie.overview
                      : 'No overview available.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),

                if (movie.director != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Director: ${movie.director}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ],
            ),
          ),
        ),

        // Cast
        SliverToBoxAdapter(child: _CastSection(provider: provider)),

        // Similar movies — reuses existing MovieRail widget
        SliverToBoxAdapter(
          child: MovieRail(
            title: 'Similar Movies',
            movies: provider.similar,
            status: provider.similarStatus,
            errorMessage: provider.similarError,
            onRetry: provider.retrySimilar,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}

class _CastSection extends StatelessWidget {
  final MovieDetailsProvider provider;

  const _CastSection({required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.castStatus != LoadStatus.loaded || provider.cast.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Cast',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: provider.cast.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final actor = provider.cast[index];
              return SizedBox(
                width: 90,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                      child: ImageHelper.hasImage(actor.profilePath)
                          ? Image.network(
                              ImageHelper.profile(actor.profilePath),
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _castFallback(context),
                            )
                          : _castFallback(context),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      actor.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      actor.character,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).hintColor,
                          ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _castFallback(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
      child: Icon(
        Icons.person,
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
      ),
    );
  }
}
