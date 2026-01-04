import 'package:auto_route/auto_route.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/managers/auth_manager/auth_manager.dart';
import 'package:flutter_infrastructure_template/core/router/auto_router.dart';
import 'package:flutter_infrastructure_template/shared/extensions/riverpod_extensions.dart';

/// Authentication route guard
///
/// This guard can be attached to specific routes to enforce authentication.
/// It's an alternative to the global guard - use this when you want
/// fine-grained control over which routes require auth.
///
/// Example usage:
/// ```dart
/// AutoRoute(
///   page: AdminRoute.page,
///   path: '/admin',
///   guards: [AuthGuard(ref)],
/// )
/// ```
class AuthGuard extends AutoRouteGuard {
  AuthGuard(this.ref);

  final Ref ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    // Get current auth state
    final authState = ref.futureValue(authManagerProvider);
    final isAuthenticated = authState?.isAuthenticated ?? false;

    if (isAuthenticated) {
      // User is authenticated, allow navigation
      resolver.next();
    } else {
      // User is not authenticated, redirect to auth page
      router.replaceAll([const AuthRoute()]);
    }
  }
}

/// Admin route guard
///
/// This guard checks if the current user has admin privileges.
/// Use this to protect admin-only routes.
///
/// Example usage:
/// ```dart
/// AutoRoute(
///   page: AdminRoute.page,
///   path: '/admin',
///   guards: [AdminGuard(ref)],
/// )
/// ```
class AdminGuard extends AutoRouteGuard {
  AdminGuard(this.ref);

  final Ref ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    // Get current auth state
    final authState = ref.futureValue(authManagerProvider);

    if (authState == null || !authState.isAuthenticated) {
      // Not authenticated, redirect to auth
      router.replaceAll([const AuthRoute()]);
      return;
    }

    if (authState.isAdmin) {
      // User has admin privileges, allow navigation
      resolver.next();
    } else {
      // User doesn't have admin privileges, redirect to dashboard
      router.replaceAll([const DashboardRoute()]);
    }
  }
}
