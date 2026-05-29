import '../../domain/entities/dashboard_stats.dart';
import '../../domain/entities/home_dashboard.dart';

final class DashboardDto {
  const DashboardDto({required this.stats, this.recentActivity = const []});

  final DashboardStatsDto stats;
  final List<String> recentActivity;

  factory DashboardDto.fromJson(Map<String, dynamic> json) {
    return DashboardDto(
      stats: DashboardStatsDto.fromJson(_map(json['stats'])),
      recentActivity: _recentActivity(json['recent']),
    );
  }

  HomeDashboard toDomain() {
    return HomeDashboard(
      stats: stats.toDomain(),
      recentActivity: recentActivity,
    );
  }

  static Map<String, dynamic> _map(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return const {};
  }

  static List<String> _recentActivity(Object? value) {
    if (value is! List) {
      return const [];
    }

    return value.map(_recentLabel).where((item) => item.isNotEmpty).toList();
  }

  static String _recentLabel(Object? value) {
    if (value is String) {
      return value.trim();
    }
    if (value is Map<String, dynamic>) {
      final title = _string(value['title'] ?? value['type'] ?? value['status']);
      final message = _string(
        value['message'] ?? value['description'] ?? value['text'],
      );
      if (title.isNotEmpty && message.isNotEmpty) {
        return '$title: $message';
      }
      if (title.isNotEmpty) {
        return title;
      }
      return message;
    }
    return '';
  }

  static String _string(Object? value) {
    return value?.toString().trim() ?? '';
  }
}

final class DashboardStatsDto {
  const DashboardStatsDto({
    required this.applications,
    required this.savedJobs,
    required this.interviews,
  });

  final int applications;
  final int savedJobs;
  final int interviews;

  factory DashboardStatsDto.fromJson(Map<String, dynamic> json) {
    return DashboardStatsDto(
      applications: _count(json['applications']),
      savedJobs: _count(json['savedJobs'] ?? json['saved']),
      interviews: _count(json['interviews']),
    );
  }

  DashboardStats toDomain() {
    return DashboardStats(
      applications: applications,
      savedJobs: savedJobs,
      interviews: interviews,
    );
  }

  static int _count(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.round();
    }
    if (value is Map<String, dynamic>) {
      return _count(value['total'] ?? value['count']);
    }
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
