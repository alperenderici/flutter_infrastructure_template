/// User role enumeration
///
/// Defines the different roles a user can have in the system.
/// This is used for authorization and role-based access control.
enum UserRole {
  /// Regular user with basic permissions
  user,

  /// Administrator with full permissions
  admin,

  /// Manager with elevated permissions
  manager;

  /// Get display name for the role
  String get displayName {
    switch (this) {
      case UserRole.user:
        return 'User';
      case UserRole.admin:
        return 'Administrator';
      case UserRole.manager:
        return 'Manager';
    }
  }

  /// Check if this role has admin privileges
  bool get isAdmin => this == UserRole.admin;

  /// Check if this role has manager or admin privileges
  bool get isManagerOrAbove =>
      this == UserRole.manager || this == UserRole.admin;
}
