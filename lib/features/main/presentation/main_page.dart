import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/router/auto_router.dart';
import 'package:flutter_infrastructure_template/features/main/presentation/widgets/app_drawer.dart';
import 'package:flutter_infrastructure_template/features/main/presentation/widgets/custom_app_bar.dart';
import 'package:flutter_infrastructure_template/shared/extensions/context_extensions.dart';

/// Main page with nested routing
///
/// This page provides the main shell of the application with
/// navigation drawer, app bar, and nested route content.
///
/// Uses AutoTabsRouter for managing nested routes.
@RoutePage()
class MainPage extends HookConsumerWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AutoTabsRouter(
      // Define nested routes
      routes: const [DashboardRoute(), SettingsRoute(), ProfileRoute()],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return Scaffold(
          // App bar
          appBar: CustomAppBar(title: _getTitle(tabsRouter.activeIndex)),

          // Navigation drawer (visible on mobile)
          drawer: context.isMobile ? const AppDrawerWidget() : null,

          // Main content area
          body: Row(
            children: [
              // Side navigation (visible on desktop/tablet)
              if (!context.isMobile)
                NavigationRail(
                  selectedIndex: tabsRouter.activeIndex,
                  onDestinationSelected: tabsRouter.setActiveIndex,
                  labelType: context.isDesktop
                      ? NavigationRailLabelType.all
                      : NavigationRailLabelType.selected,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.dashboard_outlined),
                      selectedIcon: Icon(Icons.dashboard),
                      label: Text('Dashboard'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings),
                      label: Text('Settings'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: Text('Profile'),
                    ),
                  ],
                ),

              // Vertical divider
              if (!context.isMobile)
                const VerticalDivider(thickness: 1, width: 1),

              // Page content
              Expanded(child: child),
            ],
          ),

          // Bottom navigation (visible on mobile)
          bottomNavigationBar: context.isMobile
              ? NavigationBar(
                  selectedIndex: tabsRouter.activeIndex,
                  onDestinationSelected: tabsRouter.setActiveIndex,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.dashboard_outlined),
                      selectedIcon: Icon(Icons.dashboard),
                      label: 'Dashboard',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings),
                      label: 'Settings',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ],
                )
              : null,
        );
      },
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'Dashboard';
      case 1:
        return 'Settings';
      case 2:
        return 'Profile';
      default:
        return 'App';
    }
  }
}
