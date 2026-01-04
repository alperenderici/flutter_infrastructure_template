import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Bootstrap the application
///
/// This function initializes the app, sets up error handling,
/// and wraps the app in ProviderScope for Riverpod.
///
/// Usage:
/// ```dart
/// void main() {
///   bootstrap(() => const App());
/// }
/// ```
Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations (optional - remove if you want to support all orientations)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  // Set up global error handling
  FlutterError.onError = (FlutterErrorDetails details) {
    // Log error to console in debug mode
    FlutterError.presentError(details);

    // TODO: In production, send error to crash reporting service
    // For example: FirebaseCrashlytics.instance.recordFlutterError(details);
  };

  // Handle errors outside of Flutter framework
  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    // Log error to console in debug mode
    debugPrint('PlatformDispatcher error: $error');
    debugPrint('Stack trace: $stack');

    // TODO: In production, send error to crash reporting service
    return true;
  };

  // Build the app widget
  final app = await builder();

  // Run the app wrapped in ProviderScope for Riverpod
  runApp(ProviderScope(child: app));
}
