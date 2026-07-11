// lib/data/models/cast_model.dart
//
// PURPOSE
// -------
// Data Transfer Object for a TMDB cast member (from the /credits endpoint).

import 'package:cinetrack/domain/entities/cast_entity.dart';

class CastModel extends CastEntity {
  const CastModel({
    required super.id,
    required super.name,
    required super.character,
    required super.order,
    super.profilePath,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) {
    return CastModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'Unknown',
      character: json['character'] as String? ?? '',
      order: json['order'] as int? ?? 999,
      profilePath: json['profile_path'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'character': character,
        'order': order,
        'profile_path': profilePath,
      };
}
