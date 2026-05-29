import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/jobs_repository_impl.dart';
import '../entities/job_search_query.dart';
import '../entities/job_search_result.dart';
import '../repositories/jobs_repository.dart';

final searchJobsUseCaseProvider = Provider<SearchJobsUseCase>((ref) {
  return SearchJobsUseCase(ref.watch(jobsRepositoryProvider));
});

final class SearchJobsUseCase {
  const SearchJobsUseCase(this._repository);

  final JobsRepository _repository;

  Future<JobSearchResult> call(JobSearchQuery query) {
    return _repository.searchJobs(query);
  }
}
