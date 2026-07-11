// lib/data/models/genre_model.dart
//
// PURPOSE
// -------
// Data Transfer Object for a TMDB genre. Knows how to parse itself out of
// TMDB's JSON. Extends GenreEntity so it can be used anywhere a
// GenreEntity is expected (repositories return entities, not models).

import 'package:cinetrack/domain/entities/genre_entity.dart';

class GenreModel extends GenreEntity {
  const GenreModel({
    required super.id,
    required super.name,
  });

  factory GenreModel.fromJson(Map<String, dynamic> json) {
    return GenreModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'Unknown',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}
