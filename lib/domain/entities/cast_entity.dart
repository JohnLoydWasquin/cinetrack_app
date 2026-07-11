// lib/domain/entities/cast_entity.dart
//
// PURPOSE
// -------
// Pure business object representing one cast member of a movie.

class CastEntity {
  final int id;
  final String name;
  final String character;
  final String? profilePath;
  final int order;

  const CastEntity({
    required this.id,
    required this.name,
    required this.character,
    required this.order,
    this.profilePath,
  });
}
