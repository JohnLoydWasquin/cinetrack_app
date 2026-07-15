// lib/domain/repositories/watchlist_repository.dart
//
// PURPOSE
// -------
// Domain contract for the watchlist feature. WatchlistProvider depends
// on this, not on Supabase directly.

import 'package:cinetrack/domain/entities/movie_entity.dart';

abstract class WatchlistRepository {
  Future<List<MovieEntity>> getWatchlist();
  Future<void> addToWatchlist(MovieEntity movie);
  Future<void> removeFromWatchlist(int movieId);
  Future<bool> isInWatchlist(int movieId);
}
