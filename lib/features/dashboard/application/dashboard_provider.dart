import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/features/dashboard/domain/dashboard_state.dart';

/// Dashboard provider
///
/// Provides dashboard data (simulated for demo purposes).
final dashboardProvider = FutureProvider<DashboardState>((ref) async {
  // Simulate API call
  await Future<void>.delayed(const Duration(seconds: 1));

  return const DashboardState(
    totalUsers: 1234,
    activeProjects: 56,
    revenue: 98765.43,
    recentActivities: [
      'New user registered',
      'Project completed',
      'Payment received',
      'Task assigned',
    ],
  );
});
