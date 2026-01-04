import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/features/auth/domain/auth_state.dart';
import 'package:flutter_infrastructure_template/features/auth/domain/user_model.dart';
import 'package:flutter_infrastructure_template/shared/enums/user_role.dart';

/// Authentication manager provider
///
/// This is the global authentication state manager for the application.
/// It handles sign in, sign out, and maintains the current auth state.
///
/// Example usage:
/// ```dart
/// // Sign in
/// await ref.read(authManagerProvider.notifier).signIn(email, password);
///
/// // Sign out
/// await ref.read(authManagerProvider.notifier).signOut();
///
/// // Check auth state
/// final authState = ref.watch(authManagerProvider);
/// if (authState.value?.isAuthenticated ?? false) {
///   // User is authenticated
/// }
/// ```
final authManagerProvider = AsyncNotifierProvider<AuthManager, AuthState>(
  AuthManager.new,
);

/// Authentication manager
///
/// Manages user authentication state including sign in, sign out,
/// and session persistence.
class AuthManager extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    // TODO: Check for existing session in local storage
    // For now, return unauthenticated state
    return const AuthState();
  }

  /// Sign in with email and password
  ///
  /// This is a simplified implementation for demonstration purposes.
  /// In a real app, this would call an authentication API.
  Future<void> signIn(String email, String password) async {
    // Set loading state
    state = const AsyncLoading();

    // Simulate API call
    state = await AsyncValue.guard(() async {
      await Future<void>.delayed(const Duration(seconds: 1));

      // Simple validation (for demo purposes)
      if (email.isEmpty || password.isEmpty) {
        throw Exception('Email and password are required');
      }

      if (!email.contains('@')) {
        throw Exception('Invalid email format');
      }

      if (password.length < 6) {
        throw Exception('Password must be at least 6 characters');
      }

      // Determine role based on email (for demo purposes)
      final role = email.contains('admin')
          ? UserRole.admin
          : email.contains('manager')
          ? UserRole.manager
          : UserRole.user;

      // Create user model
      final user = UserModel(
        id: '${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        name: email.split('@')[0],
        role: role,
        createdAt: DateTime.now(),
      );

      // TODO: Save authentication token to local storage

      return AuthState(isAuthenticated: true, user: user);
    });
  }

  /// Sign out the current user
  Future<void> signOut() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));

      // TODO: Clear authentication token from local storage

      return const AuthState();
    });
  }

  /// Update user profile
  Future<void> updateProfile(UserModel updatedUser) async {
    final currentState = state.value;
    if (currentState == null || !currentState.isAuthenticated) {
      return;
    }

    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));

      // TODO: Update user profile via API

      return AuthState(isAuthenticated: true, user: updatedUser);
    });
  }

  /// Check if user is authenticated
  bool get isAuthenticated => state.value?.isAuthenticated ?? false;

  /// Get current user
  UserModel? get currentUser => state.value?.user;
}
