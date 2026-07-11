// lib/data/repositories/movie_repository_impl.dart
//
// PURPOSE
// -------
// Concrete implementation of MovieRepository, backed by MovieService.
// MovieModel already extends MovieEntity (same for CastModel/CastEntity),
// so no extra mapping step is needed — the models ARE entities, just
// with JSON parsing bolted on. This class exists so the domain/
// presentation layers depend on an interface, not on MovieService/TMDB
// directly.

import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/entities/cast_entity.dart';
import 'package:cinetrack/domain/repositories/movie_repository.dart';
import 'package:cinetrack/data/services/movie_service.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieService _movieService;

  MovieRepositoryImpl({MovieService? movieService})
      : _movieService = movieService ?? MovieService();

  @override
  Future<List<MovieEntity>> getTrendingMovies({int page = 1}) =>
      _movieService.getTrendingMovies(page: page);

  @override
  Future<List<MovieEntity>> getPopularMovies({int page = 1}) =>
      _movieService.getPopularMovies(page: page);

  @override
  Future<List<MovieEntity>> getUpcomingMovies({int page = 1}) =>
      _movieService.getUpcomingMovies(page: page);

  @override
  Future<List<MovieEntity>> getTopRatedMovies({int page = 1}) =>
      _movieService.getTopRatedMovies(page: page);

  @override
  Future<List<MovieEntity>> getSimilarMovies(int movieId, {int page = 1}) =>
      _movieService.getSimilarMovies(movieId, page: page);

  @override
  Future<MovieEntity> getMovieDetails(int movieId) =>
      _movieService.getMovieDetails(movieId);

  @override
  Future<List<CastEntity>> getMovieCast(int movieId) =>
      _movieService.getMovieCast(movieId);

  @override
  Future<String?> getTrailerKey(int movieId) =>
      _movieService.getTrailerKey(movieId);
}
