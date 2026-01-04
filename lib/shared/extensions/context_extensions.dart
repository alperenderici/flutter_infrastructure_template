import 'package:flutter/material.dart';

/// BuildContext extensions for convenience and cleaner code
///
/// These extensions provide quick access to common operations like
/// getting screen dimensions, responsive values, and showing snackbars.
extension BuildContextX on BuildContext {
  /// Get the screen width
  double get width => MediaQuery.of(this).size.width;

  /// Get the screen height
  double get height => MediaQuery.of(this).size.height;

  /// Get responsive value based on screen size
  ///
  /// Returns [desktop] value for screens >= 1100px
  /// Returns [tablet] value (or desktop if tablet is null) for screens >= 850px
  /// Returns [mobile] value for screens < 850px
  ///
  /// Example:
  /// ```dart
  /// final padding = context.responsive(
  ///   mobile: 8.0,
  ///   tablet: 12.0,
  ///   desktop: 16.0,
  /// );
  /// ```
  T responsive<T>({required T mobile, T? tablet, required T desktop}) {
    final screenWidth = width;
    if (screenWidth >= 1100) {
      return desktop;
    } else if (screenWidth >= 850 && tablet != null) {
      return tablet;
    } else {
      return mobile;
    }
  }

  /// Show a snackbar with a message
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : null,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show a success snackbar
  void showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show an error snackbar
  void showErrorSnackBar(String message) {
    showSnackBar(message, isError: true);
  }

  /// Check if the current screen is mobile
  bool get isMobile => width < 850;

  /// Check if the current screen is tablet
  bool get isTablet => width >= 850 && width < 1100;

  /// Check if the current screen is desktop
  bool get isDesktop => width >= 1100;

  /// Get the theme
  ThemeData get theme => Theme.of(this);

  /// Get the text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Get the color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}
