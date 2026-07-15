// lib/presentation/providers/movie_provider.dart
//
// PURPOSE
// -------
// Owns the four home-screen movie lists (trending/popular/upcoming/top
// rated). Each section tracks its own LoadStatus independently, so if
// (say) upcoming fails to load but the other three succeed, only the
// upcoming rail shows an error+retry — the rest of the screen still works.

import 'package:flutter/material.dart';

import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/repositories/movie_repository.dart';
import 'package:cinetrack/data/repositories/movie_repository_impl.dart';

class _Section {
  LoadStatus status = LoadStatus.initial;
  List<MovieEntity> movies = [];
  String? errorMessage;
}

class MovieProvider extends ChangeNotifier {
  final MovieRepository _repository;

  MovieProvider({MovieRepository? repository})
      : _repository = repository ?? MovieRepositoryImpl();

  final _Section _trending = _Section();
  final _Section _popular = _Section();
  final _Section _upcoming = _Section();
  final _Section _topRated = _Section();

  List<MovieEntity> get trendingMovies => _trending.movies;
  List<MovieEntity> get popularMovies => _popular.movies;
  List<MovieEntity> get upcomingMovies => _upcoming.movies;
  List<MovieEntity> get topRatedMovies => _topRated.movies;

  LoadStatus get trendingStatus => _trending.status;
  LoadStatus get popularStatus => _popular.status;
  LoadStatus get upcomingStatus => _upcoming.status;
  LoadStatus get topRatedStatus => _topRated.status;

  String? get trendingError => _trending.errorMessage;
  String? get popularError => _popular.errorMessage;
  String? get upcomingError => _upcoming.errorMessage;
  String? get topRatedError => _topRated.errorMessage;

  /// Kicks off all four fetches in parallel. Safe to call multiple times
  /// (e.g. pull-to-refresh) — each call just re-runs the loads.
  Future<void> loadHomeData() async {
    await Future.wait([
      _load(_trending, () => _repository.getTrendingMovies()),
      _load(_popular, () => _repository.getPopularMovies()),
      _load(_upcoming, () => _repository.getUpcomingMovies()),
      _load(_topRated, () => _repository.getTopRatedMovies()),
    ]);
  }

  Future<void> retryTrending() =>
      _load(_trending, () => _repository.getTrendingMovies());
  Future<void> retryPopular() =>
      _load(_popular, () => _repository.getPopularMovies());
  Future<void> retryUpcoming() =>
      _load(_upcoming, () => _repository.getUpcomingMovies());
  Future<void> retryTopRated() =>
      _load(_topRated, () => _repository.getTopRatedMovies());

  Future<void> _load(
    _Section section,
    Future<List<MovieEntity>> Function() fetch,
  ) async {
    section.status = LoadStatus.loading;
    section.errorMessage = null;
    notifyListeners();

    try {
      section.movies = await fetch();
      section.status = LoadStatus.loaded;
    } on AppException catch (e) {
      section.status = LoadStatus.error;
      section.errorMessage = e.message;
    } catch (_) {
      section.status = LoadStatus.error;
      section.errorMessage = 'Something went wrong. Please try again.';
    }
    notifyListeners();
  }
}
