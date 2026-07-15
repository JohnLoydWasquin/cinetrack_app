// lib/data/repositories/watchlist_repository_impl.dart

import 'package:cinetrack/core/constants/supabase_constants.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/repositories/watchlist_repository.dart';
import 'package:cinetrack/data/datasource/supabase_movie_collection_datasource.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  final SupabaseMovieCollectionDataSource _dataSource;

  WatchlistRepositoryImpl({SupabaseMovieCollectionDataSource? dataSource})
      : _dataSource = dataSource ??
            SupabaseMovieCollectionDataSource(
              tableName: SupabaseConstants.watchlistTable,
            );

  @override
  Future<List<MovieEntity>> getWatchlist() => _dataSource.getAll();

  @override
  Future<void> addToWatchlist(MovieEntity movie) => _dataSource.add(movie);

  @override
  Future<void> removeFromWatchlist(int movieId) =>
      _dataSource.remove(movieId);

  @override
  Future<bool> isInWatchlist(int movieId) => _dataSource.contains(movieId);
}
