import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../jobs/domain/entities/job_search_result.dart';
import '../../data/repositories/saved_jobs_repository_impl.dart';
import '../repositories/saved_jobs_repository.dart';

final getSavedJobsUseCaseProvider = Provider<GetSavedJobsUseCase>((ref) {
  return GetSavedJobsUseCase(ref.watch(savedJobsRepositoryProvider));
});

final class GetSavedJobsUseCase {
  const GetSavedJobsUseCase(this._repository);

  final SavedJobsRepository _repository;

  Future<JobSearchResult> call({int page = 1, int limit = 20}) {
    return _repository.getSavedJobs(page: page, limit: limit);
  }
}
