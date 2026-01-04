import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/managers/auth_manager/auth_manager.dart';
import 'package:flutter_infrastructure_template/features/auth/domain/auth_state.dart';

/// Auth page provider
///
/// This provider wraps the auth manager for use in the auth page.
/// It provides access to auth state and auth actions.
final authPageProvider = Provider<AuthPageNotifier>((ref) {
  return AuthPageNotifier(ref);
});

/// Auth page notifier
///
/// Provides methods for authentication actions and access to auth state.
class AuthPageNotifier {
  AuthPageNotifier(this.ref);

  final Ref ref;

  /// Get current auth state
  AsyncValue<AuthState> get authState => ref.watch(authManagerProvider);

  /// Sign in with email and password
  Future<void> signIn(String email, String password) async {
    await ref.read(authManagerProvider.notifier).signIn(email, password);
  }

  /// Sign out
  Future<void> signOut() async {
    await ref.read(authManagerProvider.notifier).signOut();
  }
}
