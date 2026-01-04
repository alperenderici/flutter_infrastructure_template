/// Storage key constants for local persistence
///
/// Centralized storage keys ensure consistency across the app
/// and make it easy to track what data is being persisted.
class StorageKeys {
  /// Key for storing authentication token
  static const String authToken = 'auth_token';

  /// Key for storing user ID
  static const String userId = 'user_id';

  /// Key for storing theme mode (light/dark)
  static const String themeMode = 'theme_mode';

  /// Key for storing language preference
  static const String language = 'language';

  /// Key for storing user preferences
  static const String userPreferences = 'user_preferences';

  /// Key for storing last sync time
  static const String lastSyncTime = 'last_sync_time';

  /// Key for storing cached user data
  static const String cachedUserData = 'cached_user_data';

  /// Key for onboarding completion status
  static const String onboardingCompleted = 'onboarding_completed';
}
