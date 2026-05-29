import '../entities/job.dart';
import '../entities/job_search_query.dart';
import '../entities/job_search_result.dart';

abstract interface class JobsRepository {
  Future<JobSearchResult> searchJobs(JobSearchQuery query);

  Future<Job> getJobDetail(String id);

  Future<void> saveJob(String id);

  Future<void> unsaveJob(String id);
}
