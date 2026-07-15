import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/core/utils/image_helper.dart';
import 'package:cinetrack/core/routes/app_routes.dart';
import 'package:cinetrack/core/widgets/app_error_widget.dart';
import 'package:cinetrack/core/widgets/empty_state_widget.dart';
import 'package:cinetrack/core/widgets/loading_widget.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/presentation/providers/favorites_provider.dart';
import 'package:cinetrack/presentation/providers/movie_provider.dart';
import 'package:cinetrack/presentation/providers/search_provider.dart';
import 'package:cinetrack/presentation/widgets/custom_search_bar.dart';
import 'package:cinetrack/presentation/widgets/movie_card.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SearchView();
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        context.read<FavoritesProvider>().loadFavorites();
        final movies = context.read<MovieProvider>();
        if (movies.trendingStatus == LoadStatus.initial) {
          movies.loadHomeData();
        }
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final search = context.watch<SearchProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: CustomSearchBar(
              controller: _controller,
              autofocus: false,
              hintText: 'Search movie titles',
              onChanged: context.read<SearchProvider>().updateQuery,
              onClear: () => FocusScope.of(context).unfocus(),
            ),
          ),
          Expanded(child: _SearchBody(search: search)),
        ],
      ),
    );
  }
}

class _SearchBody extends StatelessWidget {
  final SearchProvider search;

  const _SearchBody({required this.search});

  @override
  Widget build(BuildContext context) {
    switch (search.status) {
      case LoadStatus.initial:
        return const _BrowseFeed();
      case LoadStatus.loading:
        return const LoadingWidget(message: 'Searching movies...');
      case LoadStatus.error:
        return AppErrorWidget(
          message: search.errorMessage ?? 'Could not search for movies.',
          onRetry: search.retry,
        );
      case LoadStatus.loaded:
        if (search.results.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.movie_filter_outlined,
            title: 'No movies found',
            subtitle: 'Try a different title or a shorter search term.',
          );
        }
        return _SearchResults(search: search);
    }
  }
}

/// A quick, vertical recommendation list inspired by streaming search pages.
/// It is intentionally optimized for scanning titles and opening a detail
/// page, rather than forcing users to swipe through several poster rails.
class _BrowseFeed extends StatelessWidget {
  const _BrowseFeed();

  @override
  Widget build(BuildContext context) {
    final movies = context.watch<MovieProvider>();
    final recommendations = movies.trendingMovies.isNotEmpty
        ? movies.trendingMovies
        : movies.popularMovies;
    final status = movies.trendingMovies.isNotEmpty ||
            movies.trendingStatus != LoadStatus.initial
        ? movies.trendingStatus
        : movies.popularStatus;
    final errorMessage = movies.trendingMovies.isNotEmpty ||
            movies.trendingStatus != LoadStatus.initial
        ? movies.trendingError
        : movies.popularError;

    switch (status) {
      case LoadStatus.initial:
      case LoadStatus.loading:
        return const LoadingWidget(message: 'Loading recommendations...');
      case LoadStatus.error:
        return AppErrorWidget(
          message: errorMessage ?? 'Could not load recommendations.',
          onRetry: movies.loadHomeData,
        );
      case LoadStatus.loaded:
        return RefreshIndicator(
          onRefresh: movies.loadHomeData,
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            itemCount: recommendations.length + 1,
            separatorBuilder: (_, index) =>
                index == 0 ? const SizedBox(height: 14) : const SizedBox(height: 12),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recommended movies',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Popular picks to help you decide faster.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).hintColor,
                          ),
                    ),
                  ],
                );
              }
              return _RecommendationRow(movie: recommendations[index - 1]);
            },
          ),
        );
    }
  }
}

class _RecommendationRow extends StatelessWidget {
  final MovieEntity movie;

  const _RecommendationRow({required this.movie});

  void _openDetails(BuildContext context) {
    Navigator.pushNamed(
      context,
      AppRoutes.movieDetails,
      arguments: movie.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final usesBackdrop = ImageHelper.hasImage(movie.backdropPath);
    final thumbnailPath = usesBackdrop ? movie.backdropPath : movie.posterPath;
    final thumbnailUrl = usesBackdrop
        ? ImageHelper.backdrop(thumbnailPath)
        : ImageHelper.poster(thumbnailPath);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _openDetails(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 128,
                  height: 76,
                  child: ImageHelper.hasImage(thumbnailPath)
                      ? Image.network(
                          thumbnailUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _thumbnailFallback(context),
                        )
                      : _thumbnailFallback(context),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  movie.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.outlined(
                tooltip: 'View details',
                onPressed: () => _openDetails(context),
                icon: const Icon(Icons.play_arrow_rounded),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _thumbnailFallback(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
      child: Icon(
        Icons.movie_outlined,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

class _SearchResults extends StatelessWidget {
  final SearchProvider search;

  const _SearchResults({required this.search});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();

    return LayoutBuilder(
      builder: (context, constraints) {
        const horizontalPadding = 20.0;
        const spacing = 14.0;
        final columns = constraints.maxWidth >= 700 ? 4 : 2;
        final cardWidth =
            (constraints.maxWidth - (horizontalPadding * 2) - spacing * (columns - 1)) /
                columns;
        final posterHeight = cardWidth * 1.45;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 2, 20, 8),
              child: Text(
                '${search.results.length} results for “${search.query}”',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: spacing,
                  mainAxisExtent: posterHeight + 56,
                ),
                itemCount: search.results.length,
                itemBuilder: (context, index) {
                  final movie = search.results[index];
                  return MovieCard(
                    movie: movie,
                    width: cardWidth,
                    height: posterHeight,
                    isFavorite: favorites.isFavorite(movie.id),
                    onFavoriteToggle: favorites.toggle,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
