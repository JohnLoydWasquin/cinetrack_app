// lib/core/constants/api_constants.dart
//
// PURPOSE
// -------
// Single source of truth for every TMDB endpoint and API-related constant.
// The actual API key and base URLs are pulled from the .env file at runtime
// via flutter_dotenv — nothing sensitive is ever hardcoded here.
//
// USAGE
// -----
// Make sure main.dart calls `await dotenv.load(fileName: ".env");`
// BEFORE runApp(), otherwise these getters will throw.

import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  ApiConstants._(); // prevent instantiation — this is a static-only class

  // ---------------------------------------------------------------------
  // Environment-driven values
  // ---------------------------------------------------------------------
  static String get apiKey => dotenv.env['TMDB_API_KEY'] ?? '';
  static String get baseUrl =>
      dotenv.env['TMDB_BASE_URL'] ?? 'https://api.themoviedb.org/3';
  static String get imageBaseUrl =>
      dotenv.env['TMDB_IMAGE_BASE_URL'] ?? 'https://image.tmdb.org/t/p';

  // ---------------------------------------------------------------------
  // Image sizes (TMDB serves multiple resolutions per image)
  // ---------------------------------------------------------------------
  static const String posterSizeSmall = 'w185';
  static const String posterSizeMedium = 'w342';
  static const String posterSizeLarge = 'w500';
  static const String backdropSize = 'w1280';
  static const String profileSize = 'w185';
  static const String originalSize = 'original';

  // ---------------------------------------------------------------------
  // Endpoints — movies
  // ---------------------------------------------------------------------
  static const String trendingMovies = '/trending/movie/week';
  static const String popularMovies = '/movie/popular';
  static const String upcomingMovies = '/movie/upcoming';
  static const String topRatedMovies = '/movie/top_rated';
  static const String nowPlayingMovies = '/movie/now_playing';

  /// Movie details — append the movie id: movieDetails(id)
  static String movieDetails(int movieId) => '/movie/$movieId';

  /// Credits (cast & crew) for a given movie id
  static String movieCredits(int movieId) => '/movie/$movieId/credits';

  /// Similar movies for a given movie id
  static String similarMovies(int movieId) => '/movie/$movieId/similar';

  /// Videos (trailers) for a given movie id
  static String movieVideos(int movieId) => '/movie/$movieId/videos';

  /// Genre list
  static const String genreList = '/genre/movie/list';

  // ---------------------------------------------------------------------
  // Endpoints — search
  // ---------------------------------------------------------------------
  static const String searchMovies = '/search/movie';

  // ---------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------

  /// Builds a full poster image URL from a TMDB poster_path.
  static String posterUrl(String? path, {String size = posterSizeMedium}) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/$size$path';
  }

  /// Builds a full backdrop image URL from a TMDB backdrop_path.
  static String backdropUrl(String? path, {String size = backdropSize}) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/$size$path';
  }

  /// Builds a full profile (cast headshot) image URL.
  static String profileUrl(String? path, {String size = profileSize}) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/$size$path';
  }
}
