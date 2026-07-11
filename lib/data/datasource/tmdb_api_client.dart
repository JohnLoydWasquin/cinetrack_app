// lib/data/datasource/tmdb_api_client.dart
//
// PURPOSE
// -------
// The ONE place that actually calls http.get() against TMDB. Every
// data-layer service (MovieService, SearchService, ...) goes through
// this client instead of using the http package directly. That gives us,
// in one spot:
//   - connectivity check before every request (fail fast, no hanging UI)
//   - a request timeout
//   - consistent status-code -> AppException mapping
//   - automatic api_key + language query params on every call
//
// Nothing above the data layer should import `package:http` directly.

import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:cinetrack/core/constants/api_constants.dart';
import 'package:cinetrack/core/services/network_info.dart';
import 'package:cinetrack/core/utils/app_exceptions.dart';

class TmdbApiClient {
  final http.Client _httpClient;
  final NetworkInfo _networkInfo;

  TmdbApiClient({
    http.Client? httpClient,
    NetworkInfo? networkInfo,
  })  : _httpClient = httpClient ?? http.Client(),
        _networkInfo = networkInfo ?? NetworkInfoImpl();

  static const Duration _timeout = Duration(seconds: 15);

  /// Performs a GET request against [endpoint] (e.g. "/movie/popular"),
  /// merging in [queryParams] plus the api_key and language, and returns
  /// the decoded JSON body as a Map.
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? queryParams,
  }) async {
    final connected = await _networkInfo.isConnected;
    if (!connected) {
      throw const NoInternetException();
    }

    final params = <String, String>{
      'api_key': ApiConstants.apiKey,
      'language': 'en-US',
      ...?queryParams,
    };

    final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint')
        .replace(queryParameters: params);

    try {
      final response = await _httpClient.get(uri).timeout(_timeout);
      return _handleResponse(response);
    } on http.ClientException {
      throw const ApiException('Could not reach the server. Please try again.');
    } on FormatException {
      throw const ParsingException();
    }
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        try {
          return jsonDecode(response.body) as Map<String, dynamic>;
        } on FormatException {
          throw const ParsingException();
        }
      case 401:
        throw const ApiException(
          'Invalid TMDB API key. Check your .env file.',
          statusCode: 401,
        );
      case 404:
        throw const ApiException('The requested resource was not found.',
            statusCode: 404);
      case 429:
        throw const ApiException(
          'Too many requests. Please wait a moment and try again.',
          statusCode: 429,
        );
      default:
        throw ApiException(
          'Something went wrong (status ${response.statusCode}). Please try again.',
          statusCode: response.statusCode,
        );
    }
  }

  void dispose() => _httpClient.close();
}
