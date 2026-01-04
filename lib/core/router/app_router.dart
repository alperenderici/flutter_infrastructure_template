/// Route path constants
///
/// Centralizing route paths makes it easy to update URLs and ensures
/// consistency across the application.
class RoutePaths {
  // Root paths
  static const String auth = '/auth';
  static const String main = '/main';

  // Nested paths under main
  static const String dashboard = 'dashboard';
  static const String settings = 'settings';
  static const String profile = 'profile';

  // Example of path with parameter
  // static const String userProfile = 'profile/:userId';
}
