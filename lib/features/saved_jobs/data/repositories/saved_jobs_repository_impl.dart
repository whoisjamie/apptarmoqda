import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../jobs/domain/entities/job_search_result.dart';
import '../../domain/repositories/saved_jobs_repository.dart';
import '../datasources/saved_jobs_remote_data_source.dart';

final savedJobsRepositoryProvider = Provider<SavedJobsRepository>((ref) {
  return SavedJobsRepositoryImpl(ref.watch(savedJobsRemoteDataSourceProvider));
});

final class SavedJobsRepositoryImpl implements SavedJobsRepository {
  const SavedJobsRepositoryImpl(this._remoteDataSource);

  final SavedJobsRemoteDataSource _remoteDataSource;

  @override
  Future<JobSearchResult> getSavedJobs({int page = 1, int limit = 20}) async {
    final response = await _remoteDataSource.getSavedJobs(
      page: page,
      limit: limit,
    );
    return response.toDomain();
  }

  @override
  Future<void> removeSavedJob(String id) {
    return _remoteDataSource.removeSavedJob(id);
  }
}
