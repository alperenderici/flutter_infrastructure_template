import 'package:flutter/material.dart';
import 'package:flutter_infrastructure_template/shared/extensions/context_extensions.dart';

/// Responsive layout builder widget
///
/// This widget makes it easy to build responsive layouts by providing
/// separate builders for mobile, tablet, and desktop.
///
/// Example usage:
/// ```dart
/// ResponsiveLayout(
///   mobile: (context) => MobileHomePage(),
///   tablet: (context) => TabletHomePage(),
///   desktop: (context) => DesktopHomePage(),
/// )
/// ```
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    required this.mobile,
    this.tablet,
    required this.desktop,
    super.key,
  });

  final Widget Function(BuildContext) mobile;
  final Widget Function(BuildContext)? tablet;
  final Widget Function(BuildContext) desktop;

  @override
  Widget build(BuildContext context) {
    if (context.isDesktop) {
      return desktop(context);
    } else if (context.isTablet && tablet != null) {
      return tablet!(context);
    } else {
      return mobile(context);
    }
  }
}

/// Responsive value builder
///
/// Returns different values based on screen size.
/// This is useful for responsive padding, sizes, etc.
///
/// Example:
/// ```dart
/// final padding = ResponsiveValue(
///   mobile: 8.0,
///   tablet: 12.0,
///   desktop: 16.0,
/// ).value(context);
/// ```
class ResponsiveValue<T> {
  const ResponsiveValue({
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  final T mobile;
  final T? tablet;
  final T desktop;

  T value(BuildContext context) {
    return context.responsive<T>(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }
}

/// Responsive grid with automatic column count
///
/// Displays items in a grid with responsive column count
/// based on screen size.
///
/// Example:
/// ```dart
/// ResponsiveGrid(
///   children: [
///     StatsCard(title: 'Users', value: '1,234'),
///     StatsCard(title: 'Revenue', value: '\$5,678'),
///     StatsCard(title: 'Orders', value: '90'),
///   ],
/// )
/// ```
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    required this.children,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 3,
    this.spacing = 16,
    this.runSpacing,
    super.key,
  });

  final List<Widget> children;
  final int mobileColumns;
  final int tabletColumns;
  final int desktopColumns;
  final double spacing;
  final double? runSpacing;

  @override
  Widget build(BuildContext context) {
    final columnCount = context.responsive<int>(
      mobile: mobileColumns,
      tablet: tabletColumns,
      desktop: desktopColumns,
    );

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columnCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: runSpacing ?? spacing,
        childAspectRatio: 1.5,
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}

/// Responsive padding wrapper
class ResponsivePadding extends StatelessWidget {
  const ResponsivePadding({
    required this.child,
    this.mobile = 16.0,
    this.tablet,
    this.desktop = 24.0,
    super.key,
  });

  final Widget child;
  final double mobile;
  final double? tablet;
  final double desktop;

  @override
  Widget build(BuildContext context) {
    final padding = context.responsive<double>(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );

    return Padding(padding: EdgeInsets.all(padding), child: child);
  }
}
