import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../../../jobs/data/models/job_dto.dart';
import '../models/dashboard_dto.dart';

final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  return HomeRemoteDataSource(ref.watch(apiClientProvider));
});

final class HomeRemoteDataSource {
  const HomeRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<DashboardDto> getDashboard() async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.profile.dashboard,
      decoder: _mapOrEmpty,
    );

    return DashboardDto.fromJson(data ?? const {});
  }

  Future<List<JobDto>> getRecommendedJobs({int limit = 20}) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.jobs.recommended,
      queryParameters: {'limit': limit},
      decoder: _mapOrEmpty,
    );

    final jobsJson = data?['jobs'];
    if (jobsJson is List) {
      return jobsJson
          .whereType<Map<String, dynamic>>()
          .map(JobDto.fromJson)
          .toList();
    }
    return const [];
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) {
      return json;
    }
    return const {};
  }
}
