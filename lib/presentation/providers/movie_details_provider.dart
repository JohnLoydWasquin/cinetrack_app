import 'package:flutter/material.dart';

import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/domain/entities/cast_entity.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/repositories/movie_repository.dart';
import 'package:cinetrack/data/repositories/movie_repository_impl.dart';

class MovieDetailsProvider extends ChangeNotifier {
  final MovieRepository _repository;
  final int movieId;

  MovieDetailsProvider({
    required this.movieId,
    MovieRepository? repository,
  }) : _repository = repository ?? MovieRepositoryImpl();

  // --- Details ---
  LoadStatus _detailsStatus = LoadStatus.initial;
  LoadStatus get detailsStatus => _detailsStatus;
  MovieEntity? _movie;
  MovieEntity? get movie => _movie;
  String? _detailsError;
  String? get detailsError => _detailsError;

  // --- Cast ---
  LoadStatus _castStatus = LoadStatus.initial;
  LoadStatus get castStatus => _castStatus;
  List<CastEntity> _cast = [];
  List<CastEntity> get cast => _cast;

  // --- Similar movies ---
  LoadStatus _similarStatus = LoadStatus.initial;
  LoadStatus get similarStatus => _similarStatus;
  List<MovieEntity> _similar = [];
  List<MovieEntity> get similar => _similar;
  String? _similarError;
  String? get similarError => _similarError;

  // --- Trailer ---
  String? _trailerKey;
  String? get trailerKey => _trailerKey;
  bool _trailerLoaded = false;
  bool get hasTrailer => _trailerLoaded && _trailerKey != null;

  /// Kicks off all four fetches in parallel. Call once from initState.
  Future<void> loadAll() async {
    await Future.wait([
      _loadDetails(),
      _loadCast(),
      _loadSimilar(),
      _loadTrailer(),
    ]);
  }

  Future<void> retryDetails() => _loadDetails();
  Future<void> retrySimilar() => _loadSimilar();

  Future<void> _loadDetails() async {
    _detailsStatus = LoadStatus.loading;
    _detailsError = null;
    notifyListeners();
    try {
      _movie = await _repository.getMovieDetails(movieId);
      _detailsStatus = LoadStatus.loaded;
    } on AppException catch (e) {
      _detailsStatus = LoadStatus.error;
      _detailsError = e.message;
    } catch (_) {
      _detailsStatus = LoadStatus.error;
      _detailsError = 'Something went wrong. Please try again.';
    }
    notifyListeners();
  }

  Future<void> _loadCast() async {
    _castStatus = LoadStatus.loading;
    notifyListeners();
    try {
      _cast = await _repository.getMovieCast(movieId);
      _castStatus = LoadStatus.loaded;
    } catch (_) {
      _castStatus = LoadStatus.error;
    }
    notifyListeners();
  }

  Future<void> _loadSimilar() async {
    _similarStatus = LoadStatus.loading;
    _similarError = null;
    notifyListeners();
    try {
      _similar = await _repository.getSimilarMovies(movieId);
      _similarStatus = LoadStatus.loaded;
    } on AppException catch (e) {
      _similarStatus = LoadStatus.error;
      _similarError = e.message;
    } catch (_) {
      _similarStatus = LoadStatus.error;
      _similarError = 'Something went wrong. Please try again.';
    }
    notifyListeners();
  }

  Future<void> _loadTrailer() async {
    try {
      _trailerKey = await _repository.getTrailerKey(movieId);
    } catch (_) {
      _trailerKey = null;
    }
    _trailerLoaded = true;
    notifyListeners();
  }
}
