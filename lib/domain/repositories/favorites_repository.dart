// lib/domain/repositories/favorites_repository.dart
//
// PURPOSE
// -------
// Domain contract for the favorites feature. FavoritesProvider depends
// on this, not on Supabase directly.

import 'package:cinetrack/domain/entities/movie_entity.dart';

abstract class FavoritesRepository {
  Future<List<MovieEntity>> getFavorites();
  Future<void> addToFavorites(MovieEntity movie);
  Future<void> removeFromFavorites(int movieId);
  Future<bool> isFavorite(int movieId);
}
