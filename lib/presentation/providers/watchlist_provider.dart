// lib/presentation/providers/watchlist_provider.dart
//
// PURPOSE
// -------
// Owns the current user's watchlist. Keeps a Set<int> of movie ids
// alongside the full list, so MovieCard's "is this saved?" check
// (isInWatchlist) is an O(1) lookup instead of scanning the list on
// every rebuild. Updates are optimistic — the UI flips immediately,
// then rolls back if the Supabase call fails.

import 'package:flutter/material.dart';

import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/repositories/watchlist_repository.dart';
import 'package:cinetrack/data/repositories/watchlist_repository_impl.dart';

class WatchlistProvider extends ChangeNotifier {
  final WatchlistRepository _repository;

  WatchlistProvider({WatchlistRepository? repository})
      : _repository = repository ?? WatchlistRepositoryImpl();

  List<MovieEntity> _movies = [];
  List<MovieEntity> get movies => _movies;

  final Set<int> _movieIds = {};

  LoadStatus _status = LoadStatus.initial;
  LoadStatus get status => _status;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool isInWatchlist(int movieId) => _movieIds.contains(movieId);

  Future<void> loadWatchlist() async {
    _status = LoadStatus.loading;
    notifyListeners();

    try {
      _movies = await _repository.getWatchlist();
      _movieIds
        ..clear()
        ..addAll(_movies.map((m) => m.id));
      _status = LoadStatus.loaded;
    } on AppException catch (e) {
      _status = LoadStatus.error;
      _errorMessage = e.message;
    } catch (_) {
      _status = LoadStatus.error;
      _errorMessage = 'Something went wrong. Please try again.';
    }
    notifyListeners();
  }

  /// Adds/removes [movie] from the watchlist, updating local state
  /// immediately and reverting if the backend call fails.
  Future<void> toggle(MovieEntity movie) async {
    final wasSaved = _movieIds.contains(movie.id);

    if (wasSaved) {
      _movieIds.remove(movie.id);
      _movies.removeWhere((m) => m.id == movie.id);
    } else {
      _movieIds.add(movie.id);
      _movies.insert(0, movie);
    }
    notifyListeners();

    try {
      if (wasSaved) {
        await _repository.removeFromWatchlist(movie.id);
      } else {
        await _repository.addToWatchlist(movie);
      }
    } catch (_) {
      // Roll back the optimistic update on failure.
      if (wasSaved) {
        _movieIds.add(movie.id);
        _movies.insert(0, movie);
      } else {
        _movieIds.remove(movie.id);
        _movies.removeWhere((m) => m.id == movie.id);
      }
      notifyListeners();
    }
  }
}
