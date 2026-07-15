// lib/data/services/auth_service.dart
//
// PURPOSE
// -------
// Real authentication via Supabase Auth (email + password). Session
// persistence, token refresh, and secure password storage are all
// handled by Supabase itself — this class just adapts Supabase's API to
// the shape AuthProvider expects, and maps Supabase's AuthException to
// our own AppException so the UI only ever deals with one error type.

import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/data/models/user_model.dart';

class AuthService {
  supabase.SupabaseClient get _client => supabase.Supabase.instance.client;

  /// Registers a new user via Supabase Auth, storing their display name in
  /// user_metadata. Requires "Confirm email" to be OFF in your Supabase
  /// project (Authentication -> Providers -> Email) for the returned
  /// session to be immediately usable — see README for setup.
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email.trim().toLowerCase(),
        password: password,
        data: {'full_name': name.trim()},
      );

      if (response.user == null) {
        throw const AppException('Could not create account. Please try again.');
      }
      if (response.session == null) {
        // "Confirm email" is likely still ON in the Supabase dashboard.
        throw const AppException(
          'Account created, but email confirmation is required before you '
          'can log in. Check your inbox, or turn off "Confirm email" in '
          'Supabase (Authentication > Providers > Email) for local testing.',
        );
      }

      return UserModel.fromSupabaseUser(response.user!);
    } on supabase.AuthException catch (e) {
      throw AppException(_authErrorMessage(e));
    }
  }

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );

      if (response.user == null) {
        throw const AppException('Invalid email or password.');
      }

      return UserModel.fromSupabaseUser(response.user!);
    } on supabase.AuthException catch (e) {
      throw AppException(_authErrorMessage(e));
    }
  }

  Future<void> logout() async {
    await _client.auth.signOut();
  }

  /// Supabase persists the session locally and restores it automatically
  /// on Supabase.initialize(), so this is effectively synchronous — kept
  /// as a Future for interface compatibility with the rest of the app.
  Future<UserModel?> getCurrentUser() async {
    final user = _client.auth.currentUser;
    return user != null ? UserModel.fromSupabaseUser(user) : null;
  }

  Future<bool> isLoggedIn() async {
    return _client.auth.currentSession != null;
  }

  /// Converts provider errors into messages the UI can act on. In particular,
  /// a disabled provider cannot be fixed from the Flutter client.
  String _authErrorMessage(supabase.AuthException error) {
    switch (error.code) {
      case 'email_provider_disabled':
      case 'signup_disabled':
        return 'Email registration is not enabled for this app yet. '
            'Enable Email and "Allow new users to sign up" in Supabase '
            'Authentication settings, then try again.';
    }

    if (error.message.toLowerCase().contains('email rate limit')) {
      return 'The project email limit has been reached. Wait until the hourly '
          'limit resets, or configure custom SMTP in Supabase.';
    }

    if (error.statusCode == '429') {
      return 'Too many attempts. Please wait a few minutes before trying again.';
    }

    return error.message;
  }
}
