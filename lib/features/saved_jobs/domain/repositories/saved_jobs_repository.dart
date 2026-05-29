import '../../../jobs/domain/entities/job_search_result.dart';

abstract interface class SavedJobsRepository {
  Future<JobSearchResult> getSavedJobs({int page = 1, int limit = 20});

  Future<void> removeSavedJob(String id);
}
