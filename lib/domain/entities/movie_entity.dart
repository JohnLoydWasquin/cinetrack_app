// lib/domain/entities/movie_entity.dart
//
// PURPOSE
// -------
// Pure business object for a Movie. Used everywhere in the domain and
// presentation layers — screens/widgets/providers should depend on THIS,
// never directly on MovieModel or raw JSON.
//
// Note: some fields (runtime, genres, productionCompanies, director) are
// only populated when the movie came from the "movie details" endpoint —
// they'll be null for movies from list endpoints (trending/popular/etc).

import 'package:cinetrack/domain/entities/genre_entity.dart';
import 'package:cinetrack/domain/entities/production_company_entity.dart';

class MovieEntity {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final String releaseDate;
  final double voteAverage;
  final int voteCount;
  final double popularity;
  final List<int> genreIds;

  // Detail-only fields (null unless fetched from /movie/{id})
  final int? runtime;
  final List<GenreEntity>? genres;
  final List<ProductionCompanyEntity>? productionCompanies;
  final String? director;

  const MovieEntity({
    required this.id,
    required this.title,
    required this.overview,
    required this.releaseDate,
    required this.voteAverage,
    required this.voteCount,
    required this.popularity,
    this.posterPath,
    this.backdropPath,
    this.genreIds = const [],
    this.runtime,
    this.genres,
    this.productionCompanies,
    this.director,
  });

  /// Convenience getter — release year only, e.g. "2024".
  String get releaseYear =>
      releaseDate.isNotEmpty && releaseDate.length >= 4
          ? releaseDate.substring(0, 4)
          : 'N/A';

  /// Convenience getter — "2h 18m" style runtime string.
  String get formattedRuntime {
    if (runtime == null || runtime == 0) return 'N/A';
    final hours = runtime! ~/ 60;
    final minutes = runtime! % 60;
    return '${hours}h ${minutes}m';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is MovieEntity && other.id == id);

  @override
  int get hashCode => id.hashCode;
}
