// lib/data/services/movie_service.dart
//
// PURPOSE
// -------
// Everything movie-related that isn't search: the four home-screen rails,
// full movie details (with director + genres + runtime), cast, similar
// movies, and trailer key lookup. Returns MovieModel/CastModel lists —
// repositories in the domain layer will convert these to plain entities
// for the rest of the app to consume.

import 'package:cinetrack/core/constants/api_constants.dart';
import 'package:cinetrack/data/datasource/tmdb_api_client.dart';
import 'package:cinetrack/data/models/movie_model.dart';
import 'package:cinetrack/data/models/cast_model.dart';

class MovieService {
  final TmdbApiClient _client;

  MovieService({TmdbApiClient? client}) : _client = client ?? TmdbApiClient();

  Future<List<MovieModel>> _fetchList(String endpoint, {int page = 1}) async {
    final json = await _client.get(endpoint, queryParams: {
      'page': '$page',
    });
    final results = (json['results'] as List? ?? [])
        .map((m) => MovieModel.fromJson(m as Map<String, dynamic>))
        .toList();
    return results;
  }

  Future<List<MovieModel>> getTrendingMovies({int page = 1}) =>
      _fetchList(ApiConstants.trendingMovies, page: page);

  Future<List<MovieModel>> getPopularMovies({int page = 1}) =>
      _fetchList(ApiConstants.popularMovies, page: page);

  Future<List<MovieModel>> getUpcomingMovies({int page = 1}) =>
      _fetchList(ApiConstants.upcomingMovies, page: page);

  Future<List<MovieModel>> getTopRatedMovies({int page = 1}) =>
      _fetchList(ApiConstants.topRatedMovies, page: page);

  Future<List<MovieModel>> getSimilarMovies(int movieId, {int page = 1}) =>
      _fetchList(ApiConstants.similarMovies(movieId), page: page);

  /// Fetches full movie details, then merges in the director's name from
  /// the separate /credits endpoint. Two API calls, one MovieModel out.
  Future<MovieModel> getMovieDetails(int movieId) async {
    final detailsJson = await _client.get(ApiConstants.movieDetails(movieId));
    var movie = MovieModel.fromJson(detailsJson);

    try {
      final creditsJson =
          await _client.get(ApiConstants.movieCredits(movieId));
      final crew = (creditsJson['crew'] as List? ?? []);
      final directorJson = crew.firstWhere(
        (c) => c['job'] == 'Director',
        orElse: () => null,
      );
      if (directorJson != null) {
        movie = movie.copyWith(director: directorJson['name'] as String?);
      }
    } catch (_) {
      // Credits failing shouldn't block showing the rest of the details.
    }

    return movie;
  }

  Future<List<CastModel>> getMovieCast(int movieId) async {
    final json = await _client.get(ApiConstants.movieCredits(movieId));
    final cast = (json['cast'] as List? ?? [])
        .map((c) => CastModel.fromJson(c as Map<String, dynamic>))
        .toList();
    cast.sort((a, b) => a.order.compareTo(b.order));
    return cast;
  }

  /// Returns the first official YouTube trailer key (for building a
  /// youtube.com/watch?v={key} URL), or null if none is available.
  Future<String?> getTrailerKey(int movieId) async {
    final json = await _client.get(ApiConstants.movieVideos(movieId));
    final videos = (json['results'] as List? ?? []);
    final trailer = videos.firstWhere(
      (v) => v['site'] == 'YouTube' && v['type'] == 'Trailer',
      orElse: () => videos.isNotEmpty ? videos.first : null,
    );
    return trailer != null ? trailer['key'] as String? : null;
  }
}
