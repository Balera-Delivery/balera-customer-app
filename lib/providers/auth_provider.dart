import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/push_notification_service.dart';
import '../services/storage_service.dart';

enum AuthStatus { initial, authenticated, unauthenticated, loading }

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  AuthService get authService => _authService;
  AuthStatus _status = AuthStatus.initial;
  UserModel? _currentUser;
  String? _errorMessage;

  AuthStatus get status => _status;
  UserModel? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  AuthProvider() {
    // Listen for global session expiration from API interceptor
    StorageService.onSessionExpired = () {
      _status = AuthStatus.unauthenticated;
      _currentUser = null;
      notifyListeners();
    };

    // Check and restore persistent auth state synchronously on startup
    final token = StorageService.getToken();
    final cachedUser = StorageService.getUser();

    if (token != null && token.isNotEmpty) {
      _status = AuthStatus.authenticated;
      _currentUser = cachedUser;
    } else {
      _status = AuthStatus.unauthenticated;
      _currentUser = null;
    }

    // Verify token with backend in background
    _verifySessionInBackground();

    // Already logged in: make sure this phone receives push notifications
    if (_status == AuthStatus.authenticated) {
      PushNotificationService.registerDevice(_authService);
    }
  }

  // Initialize and check persistent login
  Future<void> checkAuthState() async {
    final token = StorageService.getToken();
    final cachedUser = StorageService.getUser();

    if (token != null && token.isNotEmpty) {
      if (cachedUser != null) {
        _currentUser = cachedUser;
      }
      _status = AuthStatus.authenticated;
      notifyListeners();
      await _verifySessionInBackground();
    } else {
      _status = AuthStatus.unauthenticated;
      _currentUser = null;
      notifyListeners();
    }
  }

  Future<void> _verifySessionInBackground() async {
    final token = StorageService.getToken();
    if (token != null && token.isNotEmpty) {
      try {
        final profileRes = await _authService.getMe();
        if (profileRes.success && profileRes.data != null) {
          _currentUser = profileRes.data;
          await StorageService.saveUser(_currentUser!);
          notifyListeners();
        }
      } catch (_) {
        // Keep cached user and authenticated status if offline
      }
    }
  }

  // Login
  Future<bool> login(String identifier, String password) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    final response = await _authService.login(
      identifier: identifier,
      password: password,
    );

    if (response.success && response.data != null) {
      _currentUser = response.data;
      _status = AuthStatus.authenticated;
      _errorMessage = null;
      await StorageService.setOnboardingComplete(true);
      notifyListeners();
      PushNotificationService.registerDevice(_authService);
      return true;
    } else {
      _errorMessage = response.message.isNotEmpty ? response.message : 'Login failed. Please try again.';
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return false;
    }
  }

  // Register
  Future<bool> register({
    required String fullName,
    required String phoneNumber,
    String? email,
    required String password,
    String? address,
  }) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    final response = await _authService.register(
      fullName: fullName,
      phoneNumber: phoneNumber,
      email: email,
      password: password,
      address: address,
    );

    if (response.success && response.data != null) {
      _currentUser = response.data;
      _status = AuthStatus.authenticated;
      _errorMessage = null;
      await StorageService.setOnboardingComplete(true);
      notifyListeners();
      PushNotificationService.registerDevice(_authService);
      return true;
    } else {
      _errorMessage = response.message.isNotEmpty ? response.message : 'Registration failed.';
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return false;
    }
  }

  // Update Profile
  Future<bool> updateProfile({
    required String fullName,
    String? email,
    String? address,
    String? phoneNumber,
  }) async {
    _errorMessage = null;
    final response = await _authService.updateProfile(
      fullName: fullName,
      email: email,
      address: address,
      phoneNumber: phoneNumber,
    );

    if (response.success && response.data != null) {
      _currentUser = response.data;
      await StorageService.saveUser(_currentUser!);
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.message.isNotEmpty ? response.message : 'Failed to update profile.';
      notifyListeners();
      return false;
    }
  }

  // Change Password
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    _errorMessage = null;
    final response = await _authService.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );

    if (response.success) {
      return true;
    } else {
      _errorMessage = response.message.isNotEmpty ? response.message : 'Failed to update password.';
      notifyListeners();
      return false;
    }
  }

  /// Deletes the account on the server, then clears the local session like logout.
  /// Returns false and sets [errorMessage] if the server refused (e.g. wrong password).
  Future<bool> deleteAccount(String password) async {
    _errorMessage = null;
    final response = await _authService.deleteAccount(password: password);
    if (!response.success) {
      _errorMessage = response.message.isNotEmpty ? response.message : 'Could not delete your account.';
      notifyListeners();
      return false;
    }
    await StorageService.clearSession();
    await StorageService.setOnboardingComplete(false);
    _currentUser = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
    return true;
  }

  // Logout
  Future<void> logout() async {
    await _authService.logout();
    await StorageService.clearSession();
    await StorageService.setOnboardingComplete(false);
    _currentUser = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
