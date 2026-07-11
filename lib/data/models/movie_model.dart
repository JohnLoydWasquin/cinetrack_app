// lib/data/models/movie_model.dart
//
// PURPOSE
// -------
// Data Transfer Object for a TMDB movie. A single fromJson works for both:
//   - list endpoints (trending/popular/upcoming/top_rated/search) — these
//     only send genre_ids (a list of ints)
//   - the /movie/{id} details endpoint — this sends runtime, full genre
//     objects, and production_companies instead
//
// "director" isn't part of either payload — it comes from the separate
// /movie/{id}/credits endpoint, so MovieService merges it in afterwards
// via copyWith() once both calls resolve.

import 'package:cinetrack/domain/entities/movie_entity.dart';
import 'package:cinetrack/domain/entities/genre_entity.dart';
import 'package:cinetrack/domain/entities/production_company_entity.dart';
import 'package:cinetrack/data/models/genre_model.dart';
import 'package:cinetrack/data/models/production_company_model.dart';

class MovieModel extends MovieEntity {
  const MovieModel({
    required super.id,
    required super.title,
    required super.overview,
    required super.releaseDate,
    required super.voteAverage,
    required super.voteCount,
    required super.popularity,
    super.posterPath,
    super.backdropPath,
    super.genreIds,
    super.runtime,
    super.genres,
    super.productionCompanies,
    super.director,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'] as int? ?? 0,
      title: (json['title'] ?? json['original_title']) as String? ??
          'Untitled',
      overview: json['overview'] as String? ?? '',
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      releaseDate: json['release_date'] as String? ?? '',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      voteCount: json['vote_count'] as int? ?? 0,
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      genreIds: json['genre_ids'] != null
          ? List<int>.from(json['genre_ids'] as List)
          : const [],
      runtime: json['runtime'] as int?,
      genres: json['genres'] != null
          ? (json['genres'] as List)
              .map((g) => GenreModel.fromJson(g as Map<String, dynamic>))
              .toList()
          : null,
      productionCompanies: json['production_companies'] != null
          ? (json['production_companies'] as List)
              .map((c) =>
                  ProductionCompanyModel.fromJson(c as Map<String, dynamic>))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'overview': overview,
        'poster_path': posterPath,
        'backdrop_path': backdropPath,
        'release_date': releaseDate,
        'vote_average': voteAverage,
        'vote_count': voteCount,
        'popularity': popularity,
        'genre_ids': genreIds,
        'runtime': runtime,
        'genres': genres
            ?.map((g) => GenreModel(id: g.id, name: g.name).toJson())
            .toList(),
      };

  /// Returns a copy of this movie with `director` (and optionally other
  /// fields) filled in — used to merge in data from a second API call.
  MovieModel copyWith({
    String? director,
    List<GenreEntity>? genres,
    List<ProductionCompanyEntity>? productionCompanies,
    int? runtime,
  }) {
    return MovieModel(
      id: id,
      title: title,
      overview: overview,
      releaseDate: releaseDate,
      voteAverage: voteAverage,
      voteCount: voteCount,
      popularity: popularity,
      posterPath: posterPath,
      backdropPath: backdropPath,
      genreIds: genreIds,
      runtime: runtime ?? this.runtime,
      genres: genres ?? this.genres,
      productionCompanies: productionCompanies ?? this.productionCompanies,
      director: director ?? this.director,
    );
  }
}
