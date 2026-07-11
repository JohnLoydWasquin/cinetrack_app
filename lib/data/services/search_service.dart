// lib/data/services/search_service.dart
//
// PURPOSE
// -------
// Wraps the TMDB /search/movie endpoint. Kept separate from MovieService
// because search has its own concerns later (debouncing lives in
// SearchProvider, recent-searches persistence lives in its own helper) —
// this class only knows how to hit the network.

import 'package:cinetrack/core/constants/api_constants.dart';
import 'package:cinetrack/data/datasource/tmdb_api_client.dart';
import 'package:cinetrack/data/models/movie_model.dart';

class SearchService {
  final TmdbApiClient _client;

  SearchService({TmdbApiClient? client}) : _client = client ?? TmdbApiClient();

  /// Searches TMDB for movies matching [query]. Returns an empty list for
  /// a blank query rather than hitting the network with nothing to search.
  Future<List<MovieModel>> searchMovies(String query, {int page = 1}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];

    final json = await _client.get(ApiConstants.searchMovies, queryParams: {
      'query': trimmed,
      'page': '$page',
      'include_adult': 'false',
    });

    return (json['results'] as List? ?? [])
        .map((m) => MovieModel.fromJson(m as Map<String, dynamic>))
        .toList();
  }
}
