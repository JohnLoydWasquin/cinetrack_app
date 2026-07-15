import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:cinetrack/presentation/providers/favorites_provider.dart';
import 'package:cinetrack/presentation/widgets/movie_collection_view.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.read<FavoritesProvider>().loadFavorites(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    return MovieCollectionView(
      title: 'Favorites',
      emptyIcon: Icons.favorite_border_rounded,
      emptyTitle: 'No favorites yet',
      emptySubtitle: 'Tap the heart on a movie to build your favorites list.',
      removeIcon: Icons.favorite_rounded,
      removeTooltip: 'Remove from favorites',
      movies: favorites.movies,
      status: favorites.status,
      errorMessage: favorites.errorMessage,
      onRefresh: favorites.loadFavorites,
      onRemove: favorites.toggle,
    );
  }
}
