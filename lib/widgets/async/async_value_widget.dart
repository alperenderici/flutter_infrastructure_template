import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_colors.dart';

/// Widget for handling AsyncValue states consistently
///
/// This widget provides a consistent way to handle loading, error,
/// and data states for AsyncValue providers. It reduces boilerplate
/// and ensures consistent UX across the app.
///
/// Example usage:
/// ```dart
/// final userProvider = FutureProvider<User>((ref) async {
///   return await fetchUser();
/// });
///
/// @override
/// Widget build(BuildContext context, WidgetRef ref) {
///   final user = ref.watch(userProvider);
///   return AsyncValueWidget(
///     value: user,
///     builder: (user) => UserDetails(user: user),
///   );
/// }
/// ```
class AsyncValueWidget<T> extends HookConsumerWidget {
  const AsyncValueWidget({
    required this.value,
    required this.builder,
    this.loadingWidget,
    this.errorBuilder,
    this.skipError = true,
    this.skipLoadingOnRefresh = true,
    super.key,
  });

  /// The AsyncValue to handle
  final AsyncValue<T> value;

  /// Builder function for the data state
  final Widget Function(T data) builder;

  /// Optional custom loading widget
  final Widget? loadingWidget;

  /// Optional custom error builder
  final Widget Function(Object error, StackTrace stackTrace)? errorBuilder;

  /// Whether to skip error state and show previous data instead
  final bool skipError;

  /// Whether to skip loading state on refresh and show previous data instead
  final bool skipLoadingOnRefresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return value.when(
      skipError: skipError,
      skipLoadingOnRefresh: skipLoadingOnRefresh,
      error: (error, stackTrace) {
        if (errorBuilder != null) {
          return errorBuilder!(error, stackTrace);
        }
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 48, color: AppColors.error),
              const SizedBox(height: 16),
              Text(
                'Error: ${error.toString()}',
                style: const TextStyle(color: AppColors.error),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
      loading: () {
        return loadingWidget ??
            const Center(child: CircularProgressIndicator());
      },
      data: builder,
    );
  }
}

/// Simplified async value widget for common cases
///
/// This is a convenience widget that provides default loading
/// and error states with simple styling.
class SimpleAsyncValueWidget<T> extends StatelessWidget {
  const SimpleAsyncValueWidget({
    required this.value,
    required this.builder,
    this.loadingMessage,
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) builder;
  final String? loadingMessage;

  @override
  Widget build(BuildContext context) {
    return AsyncValueWidget<T>(
      value: value,
      builder: builder,
      loadingWidget: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            if (loadingMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                loadingMessage!,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ],
        ),
      ),
      errorBuilder: (error, stack) => Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: AppColors.error),
              const SizedBox(height: 16),
              const Text(
                'Oops! Something went wrong',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: const TextStyle(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
