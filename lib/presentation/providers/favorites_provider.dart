// lib/presentation/providers/favorites_provider.dart
//
// PURPOSE
// -------
// Owns the current user's favorites. Structurally identical to
// WatchlistProvider (same optimistic-update pattern) since favorites and
// watchlist are the same kind of feature aimed at a different table.

import 'package:flutter/material.dart';

import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/repositories/favorites_repository.dart';
import 'package:cinetrack/data/repositories/favorites_repository_impl.dart';

class FavoritesProvider extends ChangeNotifier {
  final FavoritesRepository _repository;

  FavoritesProvider({FavoritesRepository? repository})
      : _repository = repository ?? FavoritesRepositoryImpl();

  List<MovieEntity> _movies = [];
  List<MovieEntity> get movies => _movies;

  final Set<int> _movieIds = {};

  LoadStatus _status = LoadStatus.initial;
  LoadStatus get status => _status;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool isFavorite(int movieId) => _movieIds.contains(movieId);

  Future<void> loadFavorites() async {
    _status = LoadStatus.loading;
    notifyListeners();

    try {
      _movies = await _repository.getFavorites();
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
        await _repository.removeFromFavorites(movie.id);
      } else {
        await _repository.addToFavorites(movie);
      }
    } catch (_) {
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
