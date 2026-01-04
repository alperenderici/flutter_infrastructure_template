import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_state.freezed.dart';

/// Dashboard state model
///
/// Holds the state data for the dashboard page.
@freezed
abstract class DashboardState with _$DashboardState {
  const DashboardState._();

  const factory DashboardState({
    @Default(0) int totalUsers,
    @Default(0) int activeProjects,
    @Default(0.0) double revenue,
    @Default([]) List<String> recentActivities,
  }) = _DashboardState;
}
