// lib/domain/repositories/movie_repository.dart
//
// PURPOSE
// -------
// Domain-layer contract for anything movie-related. Providers depend on
// THIS abstract class, never on MovieService or MovieRepositoryImpl
// directly — that's what makes it possible to swap the data source (or
// mock it in tests) without touching a single provider or screen.

import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/entities/cast_entity.dart';

abstract class MovieRepository {
  Future<List<MovieEntity>> getTrendingMovies({int page});
  Future<List<MovieEntity>> getPopularMovies({int page});
  Future<List<MovieEntity>> getUpcomingMovies({int page});
  Future<List<MovieEntity>> getTopRatedMovies({int page});
  Future<List<MovieEntity>> getSimilarMovies(int movieId, {int page});
  Future<MovieEntity> getMovieDetails(int movieId);
  Future<List<CastEntity>> getMovieCast(int movieId);
  Future<String?> getTrailerKey(int movieId);
}
