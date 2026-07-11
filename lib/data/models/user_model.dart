// lib/data/models/user_model.dart
//
// PURPOSE
// -------
// Data-layer counterpart to UserEntity. Adds the fields/logic needed to
// persist a "registered user" locally: a salted-free SHA-256 password
// hash (NEVER the raw password) and JSON (de)serialization for storing
// a list of these under StorageKeys.registeredUsers.
//
// NOTE: this is intentionally simple "mock" auth for a local-only app
// with no backend (per the project spec — no Firebase). SHA-256 without
// a per-user salt is NOT production-grade security; it's here purely to
// avoid storing plaintext passwords in SharedPreferences during dev.

import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:cinetrack/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final String passwordHash;

  const UserModel({
    required super.name,
    required super.email,
    required super.joinedDate,
    required this.passwordHash,
  });

  static String hashPassword(String rawPassword) {
    return sha256.convert(utf8.encode(rawPassword)).toString();
  }

  factory UserModel.create({
    required String name,
    required String email,
    required String rawPassword,
  }) {
    return UserModel(
      name: name.trim(),
      email: email.trim().toLowerCase(),
      joinedDate: DateTime.now(),
      passwordHash: hashPassword(rawPassword),
    );
  }

  bool verifyPassword(String rawPassword) {
    return passwordHash == hashPassword(rawPassword);
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      joinedDate: DateTime.tryParse(json['joinedDate'] as String? ?? '') ??
          DateTime.now(),
      passwordHash: json['passwordHash'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'joinedDate': joinedDate.toIso8601String(),
        'passwordHash': passwordHash,
      };
}
