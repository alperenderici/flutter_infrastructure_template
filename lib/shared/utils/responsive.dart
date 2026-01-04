import 'package:flutter/material.dart';

/// Responsive widget for building different layouts based on screen size
///
/// This widget allows you to provide different widget trees for mobile,
/// tablet, and desktop layouts. The appropriate widget is rendered based
/// on the current screen width.
///
/// Example:
/// ```dart
/// Responsive(
///   mobile: MobileLayout(),
///   tablet: TabletLayout(),
///   desktop: DesktopLayout(),
/// )
/// ```
class Responsive extends StatelessWidget {
  const Responsive({
    required this.mobile,
    this.tablet,
    required this.desktop,
    super.key,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  /// Check if the current screen size is mobile (< 850px)
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 850;

  /// Check if the current screen size is tablet (850px - 1100px)
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 1100 &&
      MediaQuery.of(context).size.width >= 850;

  /// Check if the current screen size is desktop (>= 1100px)
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    // If our width is more than 1100 then we consider it a desktop
    if (size.width >= 1100) {
      return desktop;
    }
    // If width it less than 1100 and more than 850 we consider it as tablet
    else if (size.width >= 850 && tablet != null) {
      return tablet!;
    }
    // Or less than that we called it mobile
    else {
      return mobile;
    }
  }
}
