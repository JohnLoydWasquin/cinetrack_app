// lib/domain/entities/genre_entity.dart
//
// PURPOSE
// -------
// Pure business object representing a movie genre (e.g. "Action").
// Domain entities never know about JSON, HTTP, or TMDB — that's the
// data layer's job (see data/models/genre_model.dart).

class GenreEntity {
  final int id;
  final String name;

  const GenreEntity({
    required this.id,
    required this.name,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is GenreEntity && other.id == id);

  @override
  int get hashCode => id.hashCode;
}
