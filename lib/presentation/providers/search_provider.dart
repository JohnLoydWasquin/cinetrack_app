import 'dart:async';

import 'package:flutter/material.dart';

import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/data/services/search_service.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';

/// Owns a debounced TMDB movie search and guards against stale responses when
/// the user changes their query while a previous request is still in flight.
class SearchProvider extends ChangeNotifier {
  final SearchService _searchService;
  Timer? _debounce;
  int _requestId = 0;

  SearchProvider({SearchService? searchService})
      : _searchService = searchService ?? SearchService();

  String _query = '';
  String get query => _query;

  List<MovieEntity> _results = [];
  List<MovieEntity> get results => _results;

  LoadStatus _status = LoadStatus.initial;
  LoadStatus get status => _status;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void updateQuery(String value) {
    _debounce?.cancel();
    // Invalidates any in-flight request before scheduling the next query.
    _requestId++;
    _query = value.trim();
    _errorMessage = null;

    if (_query.isEmpty) {
      _results = [];
      _status = LoadStatus.initial;
      notifyListeners();
      return;
    }

    _status = LoadStatus.loading;
    notifyListeners();
    _debounce = Timer(const Duration(milliseconds: 400), _search);
  }

  Future<void> retry() => _search();

  Future<void> _search() async {
    _debounce?.cancel();
    if (_query.isEmpty) return;

    final requestId = ++_requestId;
    _status = LoadStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await _searchService.searchMovies(_query);
      if (requestId != _requestId) return;
      _results = results;
      _status = LoadStatus.loaded;
    } on AppException catch (e) {
      if (requestId != _requestId) return;
      _status = LoadStatus.error;
      _errorMessage = e.message;
    } catch (_) {
      if (requestId != _requestId) return;
      _status = LoadStatus.error;
      _errorMessage = 'Something went wrong. Please try again.';
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
