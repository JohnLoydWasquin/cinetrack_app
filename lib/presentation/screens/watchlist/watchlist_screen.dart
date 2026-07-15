import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:cinetrack/presentation/providers/watchlist_provider.dart';
import 'package:cinetrack/presentation/widgets/movie_collection_view.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.read<WatchlistProvider>().loadWatchlist(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final watchlist = context.watch<WatchlistProvider>();
    return MovieCollectionView(
      title: 'Watchlist',
      emptyIcon: Icons.bookmark_add_outlined,
      emptyTitle: 'Your watchlist is empty',
      emptySubtitle: 'Save films you want to watch and find them here.',
      removeIcon: Icons.bookmark_remove_outlined,
      removeTooltip: 'Remove from watchlist',
      movies: watchlist.movies,
      status: watchlist.status,
      errorMessage: watchlist.errorMessage,
      onRefresh: watchlist.loadWatchlist,
      onRemove: watchlist.toggle,
    );
  }
}
