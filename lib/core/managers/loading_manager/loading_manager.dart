import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Loading manager provider
///
/// This provider manages global loading state across the application.
/// It's useful for showing/hiding a global loading overlay during
/// async operations.
///
/// Example usage:
/// ```dart
/// // Show loading
/// ref.read(loadingManagerProvider.notifier).show();
///
/// // Hide loading
/// ref.read(loadingManagerProvider.notifier).hide();
///
/// // Check if loading
/// final isLoading = ref.watch(loadingManagerProvider);
/// ```
final loadingManagerProvider = StateNotifierProvider<LoadingManager, bool>((
  ref,
) {
  return LoadingManager();
});

/// Loading manager state notifier
class LoadingManager extends StateNotifier<bool> {
  LoadingManager() : super(false);

  /// Show loading indicator
  void show() {
    state = true;
  }

  /// Hide loading indicator
  void hide() {
    state = false;
  }

  /// Toggle loading state
  void toggle() {
    state = !state;
  }
}
