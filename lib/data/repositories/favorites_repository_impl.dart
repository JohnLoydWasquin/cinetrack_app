// lib/data/repositories/favorites_repository_impl.dart

import 'package:cinetrack/core/constants/supabase_constants.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/repositories/favorites_repository.dart';
import 'package:cinetrack/data/datasource/supabase_movie_collection_datasource.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final SupabaseMovieCollectionDataSource _dataSource;

  FavoritesRepositoryImpl({SupabaseMovieCollectionDataSource? dataSource})
      : _dataSource = dataSource ??
            SupabaseMovieCollectionDataSource(
              tableName: SupabaseConstants.favoritesTable,
            );

  @override
  Future<List<MovieEntity>> getFavorites() => _dataSource.getAll();

  @override
  Future<void> addToFavorites(MovieEntity movie) => _dataSource.add(movie);

  @override
  Future<void> removeFromFavorites(int movieId) =>
      _dataSource.remove(movieId);

  @override
  Future<bool> isFavorite(int movieId) => _dataSource.contains(movieId);
}
