import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../../../jobs/data/models/job_search_response_dto.dart';

final savedJobsRemoteDataSourceProvider = Provider<SavedJobsRemoteDataSource>((
  ref,
) {
  return SavedJobsRemoteDataSource(ref.watch(apiClientProvider));
});

final class SavedJobsRemoteDataSource {
  const SavedJobsRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<JobSearchResponseDto> getSavedJobs({
    int page = 1,
    int limit = 20,
  }) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.jobs.saved,
      queryParameters: {'page': page, 'limit': limit},
      decoder: _mapOrEmpty,
    );

    return JobSearchResponseDto.fromJson(data ?? const {});
  }

  Future<void> removeSavedJob(String id) async {
    await _apiClient.delete<Object?>(ApiEndpoints.jobs.save(id));
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) {
      return json;
    }
    return const {};
  }
}
