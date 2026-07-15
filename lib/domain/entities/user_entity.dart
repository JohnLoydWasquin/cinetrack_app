// lib/domain/entities/user_entity.dart
//
// PURPOSE
// -------
// Pure business object for the logged-in user. `id` is Supabase's auth
// user UUID — used as the user_id foreign key on watchlist/favorites rows.

class UserEntity {
  final String id;
  final String name;
  final String email;
  final DateTime joinedDate;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.joinedDate,
  });

  /// Used for the avatar placeholder (e.g. "John Loyd" -> "JL").
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}
