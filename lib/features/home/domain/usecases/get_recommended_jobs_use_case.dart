import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../jobs/domain/entities/job.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../repositories/home_repository.dart';

final getRecommendedJobsUseCaseProvider = Provider<GetRecommendedJobsUseCase>((
  ref,
) {
  return GetRecommendedJobsUseCase(ref.watch(homeRepositoryProvider));
});

final class GetRecommendedJobsUseCase {
  const GetRecommendedJobsUseCase(this._repository);

  final HomeRepository _repository;

  Future<List<Job>> call({int limit = 20}) {
    return _repository.getRecommendedJobs(limit: limit);
  }
}
