import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/job.dart';
import '../../domain/entities/job_search_query.dart';
import '../../domain/entities/job_search_result.dart';
import '../../domain/repositories/jobs_repository.dart';
import '../datasources/jobs_remote_data_source.dart';
import '../models/job_search_query_dto.dart';

final jobsRepositoryProvider = Provider<JobsRepository>((ref) {
  return JobsRepositoryImpl(ref.watch(jobsRemoteDataSourceProvider));
});

final class JobsRepositoryImpl implements JobsRepository {
  const JobsRepositoryImpl(this._remoteDataSource);

  final JobsRemoteDataSource _remoteDataSource;

  @override
  Future<JobSearchResult> searchJobs(JobSearchQuery query) async {
    final response = await _remoteDataSource.searchJobs(
      JobSearchQueryDto(query),
    );
    return response.toDomain();
  }

  @override
  Future<Job> getJobDetail(String id) async {
    final job = await _remoteDataSource.getJobDetail(id);
    return job.toDomain();
  }

  @override
  Future<void> saveJob(String id) {
    return _remoteDataSource.saveJob(id);
  }

  @override
  Future<void> unsaveJob(String id) {
    return _remoteDataSource.unsaveJob(id);
  }
}
