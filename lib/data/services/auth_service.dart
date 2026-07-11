// lib/data/services/auth_service.dart
//
// PURPOSE
// -------
// Local ("mock") authentication. Registered users are stored as a JSON
// list under StorageKeys.registeredUsers; the currently logged-in user
// is tracked by storing just their email under StorageKeys.currentUserEmail.
// No network calls, no Firebase — matches the project spec exactly.

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cinetrack/core/constants/storage_keys.dart';
import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/data/models/user_model.dart';

class AuthService {
  Future<List<UserModel>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(StorageKeys.registeredUsers);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List;
    return list
        .map((u) => UserModel.fromJson(u as Map<String, dynamic>))
        .toList();
  }

  Future<void> _saveUsers(List<UserModel> users) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(users.map((u) => u.toJson()).toList());
    await prefs.setString(StorageKeys.registeredUsers, raw);
  }

  /// Registers a new user. Throws [AppException] if the email is already
  /// taken. On success, logs the user in immediately.
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final users = await _loadUsers();
    final normalizedEmail = email.trim().toLowerCase();

    final exists = users.any((u) => u.email == normalizedEmail);
    if (exists) {
      throw const AppException('An account with this email already exists.');
    }

    final newUser = UserModel.create(
      name: name,
      email: normalizedEmail,
      rawPassword: password,
    );

    users.add(newUser);
    await _saveUsers(users);
    await _setCurrentUserEmail(normalizedEmail);

    return newUser;
  }

  /// Logs in an existing user. Throws [AppException] on bad credentials.
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final users = await _loadUsers();
    final normalizedEmail = email.trim().toLowerCase();

    final user = users.where((u) => u.email == normalizedEmail).firstOrNull;
    if (user == null) {
      throw const AppException('No account found with this email.');
    }
    if (!user.verifyPassword(password)) {
      throw const AppException('Incorrect password. Please try again.');
    }

    await _setCurrentUserEmail(normalizedEmail);
    return user;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.currentUserEmail);
  }

  /// Returns the currently logged-in user, or null if nobody is logged in.
  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(StorageKeys.currentUserEmail);
    if (email == null) return null;

    final users = await _loadUsers();
    return users.where((u) => u.email == email).firstOrNull;
  }

  Future<bool> isLoggedIn() async {
    final user = await getCurrentUser();
    return user != null;
  }

  Future<void> _setCurrentUserEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.currentUserEmail, email);
  }
}

extension _FirstOrNullExtension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
