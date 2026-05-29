import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../models/job_dto.dart';
import '../models/job_search_query_dto.dart';
import '../models/job_search_response_dto.dart';

final jobsRemoteDataSourceProvider = Provider<JobsRemoteDataSource>((ref) {
  return JobsRemoteDataSource(ref.watch(apiClientProvider));
});

final class JobsRemoteDataSource {
  const JobsRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<JobSearchResponseDto> searchJobs(JobSearchQueryDto query) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.jobs.openSearch,
      queryParameters: query.toQueryParameters(),
      decoder: _mapOrEmpty,
    );

    return JobSearchResponseDto.fromJson(data ?? const {});
  }

  Future<JobDto> getJobDetail(String id) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.jobs.details(id),
      decoder: _mapOrEmpty,
    );
    final jobJson = data?['job'];

    if (jobJson is Map<String, dynamic>) {
      return JobDto.fromJson(jobJson);
    }

    return JobDto.fromJson(data ?? const {});
  }

  Future<void> saveJob(String id) async {
    await _apiClient.post<Object?>(ApiEndpoints.jobs.save(id));
  }

  Future<void> unsaveJob(String id) async {
    await _apiClient.delete<Object?>(ApiEndpoints.jobs.save(id));
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) {
      return json;
    }
    return const {};
  }
}
