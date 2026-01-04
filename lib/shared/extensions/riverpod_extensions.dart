import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Riverpod Ref extensions for enhanced functionality
///
/// These extensions add useful utilities to Riverpod's Ref object,
/// making it easier to work with async operations and loading states.
extension RefX on Ref {
  /// Execute an async function with global loading overlay
  ///
  /// This extension method shows a loading indicator while the async
  /// function is executing and hides it when complete.
  ///
  /// Example:
  /// ```dart
  /// await ref.executeWithLoading(() async {
  ///   await repository.saveData();
  /// });
  /// ```
  ///
  /// Note: Requires loadingManagerProvider to be implemented
  /// Future<T> executeWithLoading<T>(Future<T> Function() function) async {
  ///   read(loadingManagerProvider.notifier).show();
  ///   try {
  ///     final result = await function();
  ///     return result;
  ///   } catch (e) {
  ///     rethrow;
  ///   } finally {
  ///     read(loadingManagerProvider.notifier).hide();
  ///   }
  /// }

  /// Safely get the value from an AsyncValue provider
  ///
  /// Returns the value if available, null otherwise.
  /// Useful for accessing async data without throwing exceptions.
  ///
  /// Example:
  /// ```dart
  /// final user = ref.futureValue(userProvider);
  /// if (user != null) {
  ///   // Use user data
  /// }
  /// ```
  T? futureValue<T>(ProviderBase<AsyncValue<T>> provider) {
    try {
      return read(provider).requireValue;
    } catch (e) {
      return null;
    }
  }

  /// Keep a provider alive for a specified duration
  ///
  /// This is useful for caching data temporarily. The provider will
  /// stay alive for the specified duration even if all listeners are removed.
  ///
  /// Example:
  /// ```dart
  /// @override
  /// Widget build() {
  ///   ref.cacheFor(Duration(minutes: 5));
  ///   final data = ref.watch(someProvider);
  ///   return SomeWidget(data);
  /// }
  /// ```
  void cacheFor(
    Duration duration, {
    VoidCallback? onProviderCancel,
    VoidCallback? onProviderDispose,
  }) {
    Timer? timer;
    final link = keepAlive();
    onCancel(() {
      onProviderCancel?.call();
      timer = Timer(duration, link.close);
    });
    onResume(() => timer?.cancel());
    onDispose(() {
      onProviderDispose?.call();
      timer?.cancel();
    });
  }
}

/// WidgetRef extensions
extension WidgetRefX on WidgetRef {
  /// Safely get the value from an AsyncValue provider (WidgetRef version)
  T? futureValue<T>(ProviderBase<AsyncValue<T>> provider) {
    try {
      return read(provider).requireValue;
    } catch (e) {
      return null;
    }
  }
}
