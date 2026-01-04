import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_infrastructure_template/features/auth/domain/user_model.dart';

part 'auth_state.freezed.dart';

/// Authentication state model
///
/// This model represents the current authentication state of the application.
/// It tracks whether a user is authenticated and stores the current user data.
@freezed
abstract class AuthState with _$AuthState {
  const AuthState._();

  const factory AuthState({
    /// Whether the user is currently authenticated
    @Default(false) bool isAuthenticated,

    /// The currently authenticated user (null if not authenticated)
    UserModel? user,

    /// Error message if authentication failed
    String? errorMessage,
  }) = _AuthState;

  /// Check if user has admin privileges
  bool get isAdmin => user?.isAdmin ?? false;

  /// Check if user has manager or admin privileges
  bool get isManagerOrAbove => user?.isManagerOrAbove ?? false;

  /// Get user display name (returns 'Guest' if not authenticated)
  String get displayName => user?.displayName ?? 'Guest';
}
