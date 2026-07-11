// lib/domain/entities/user_entity.dart
//
// PURPOSE
// -------
// Pure business object for the app's (mock, local-only) user account.
// No password field here — password handling stays entirely inside
// AuthService/UserModel in the data layer, never surfaced to the UI.

class UserEntity {
  final String name;
  final String email;
  final DateTime joinedDate;

  const UserEntity({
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
