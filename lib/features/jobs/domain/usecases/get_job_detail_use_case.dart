import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/jobs_repository_impl.dart';
import '../entities/job.dart';
import '../repositories/jobs_repository.dart';

final getJobDetailUseCaseProvider = Provider<GetJobDetailUseCase>((ref) {
  return GetJobDetailUseCase(ref.watch(jobsRepositoryProvider));
});

final class GetJobDetailUseCase {
  const GetJobDetailUseCase(this._repository);

  final JobsRepository _repository;

  Future<Job> call(String id) {
    return _repository.getJobDetail(id);
  }
}
