import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/managers/auth_manager/auth_manager.dart';
import 'package:flutter_infrastructure_template/features/dashboard/application/dashboard_provider.dart';
import 'package:flutter_infrastructure_template/features/dashboard/presentation/widgets/stats_card.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_constants.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';
import 'package:flutter_infrastructure_template/shared/extensions/context_extensions.dart';
import 'package:flutter_infrastructure_template/widgets/async/async_value_widget.dart';
import 'package:flutter_infrastructure_template/widgets/layouts/responsive_layout.dart';

/// Dashboard page
///
/// Displays key metrics and recent activities.
@RoutePage()
class DashboardPage extends HookConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardData = ref.watch(dashboardProvider);
    final authState = ref.watch(authManagerProvider);
    final user = authState.value?.user;

    return ResponsivePadding(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome message
            Text(
              'Welcome back, ${user?.name ?? 'User'}!',
              style: context.responsive<TextStyle>(
                mobile: AppTextStyles.heading3,
                desktop: AppTextStyles.heading2,
              ),
            ),
            const SizedBox(height: kDefaultMargin),
            Text(
              'Here\'s what\'s happening with your projects today.',
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: kDefaultPadding * 2),

            // Stats cards
            AsyncValueWidget(
              value: dashboardData,
              builder: (data) {
                return ResponsiveGrid(
                  mobileColumns: 1,
                  tabletColumns: 2,
                  desktopColumns: 3,
                  children: [
                    StatsCard(
                      title: 'Total Users',
                      value: data.totalUsers.toString(),
                      icon: Icons.people,
                      color: Colors.blue,
                    ),
                    StatsCard(
                      title: 'Active Projects',
                      value: data.activeProjects.toString(),
                      icon: Icons.folder,
                      color: Colors.green,
                    ),
                    StatsCard(
                      title: 'Revenue',
                      value: '\$${data.revenue.toStringAsFixed(2)}',
                      icon: Icons.attach_money,
                      color: Colors.orange,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: kDefaultPadding * 2),

            // Recent activity
            Text('Recent Activity', style: AppTextStyles.heading3),
            const SizedBox(height: kDefaultPadding),

            AsyncValueWidget(
              value: dashboardData,
              builder: (data) {
                return Card(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: data.recentActivities.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(Icons.notifications_outlined),
                        title: Text(data.recentActivities[index]),
                        subtitle: Text('Just now'),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
