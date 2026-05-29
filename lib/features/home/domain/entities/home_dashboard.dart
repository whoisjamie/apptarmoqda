import 'dashboard_stats.dart';

final class HomeDashboard {
  const HomeDashboard({required this.stats, this.recentActivity = const []});

  final DashboardStats stats;
  final List<String> recentActivity;
}
