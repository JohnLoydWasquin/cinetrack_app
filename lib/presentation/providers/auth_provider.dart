// lib/presentation/providers/auth_provider.dart
//
// PURPOSE
// -------
// The UI's only contact point with authentication. Screens call
// context.read<AuthProvider>().login(...)/.register(...)/.logout(),
// and watch context.watch<AuthProvider>() for status/currentUser/
// isLoading/errorMessage to decide what to render.

import 'package:flutter/material.dart';

import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/data/models/user_model.dart';
import 'package:cinetrack/data/services/auth_service.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;

  AuthProvider({AuthService? authService})
      : _authService = authService ?? AuthService();

  AuthStatus _status = AuthStatus.unknown;
  AuthStatus get status => _status;

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  /// Called once from SplashScreen to determine where to route the user.
  Future<void> checkAuthStatus() async {
    final user = await _authService.getCurrentUser();
    _currentUser = user;
    _status = user != null ? AuthStatus.authenticated : AuthStatus.unauthenticated;
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) {
    return _runAuthAction(() => _authService.login(
          email: email,
          password: password,
        ));
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) {
    return _runAuthAction(() => _authService.register(
          name: name,
          email: email,
          password: password,
        ));
  }

  Future<bool> _runAuthAction(Future<UserModel> Function() action) async {
    // A second click can arrive before the disabled button is rebuilt. Avoid
    // sending duplicate requests, which can trigger Supabase rate limits.
    if (_isLoading) return false;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await action();
      _currentUser = user;
      _status = AuthStatus.authenticated;
      return true;
    } on AppException catch (e) {
      _errorMessage = e.message;
      return false;
    } catch (_) {
      _errorMessage = 'Something went wrong. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
