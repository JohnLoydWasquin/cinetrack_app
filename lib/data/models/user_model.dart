// lib/data/models/user_model.dart
//
// PURPOSE
// -------
// Data-layer counterpart to UserEntity. Knows how to build itself from a
// Supabase `User` object (supabase_flutter's auth user), pulling the
// display name out of user_metadata (set at sign-up time) since Supabase
// Auth itself only stores email/id/timestamps natively.

import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:cinetrack/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.joinedDate,
  });

  factory UserModel.fromSupabaseUser(supabase.User user) {
    final metadataName = user.userMetadata?['full_name'] as String?;
    final fallbackName = user.email?.split('@').first ?? 'User';

    return UserModel(
      id: user.id,
      name: (metadataName != null && metadataName.trim().isNotEmpty)
          ? metadataName
          : fallbackName,
      email: user.email ?? '',
      joinedDate: DateTime.tryParse(user.createdAt) ?? DateTime.now(),
    );
  }
}
