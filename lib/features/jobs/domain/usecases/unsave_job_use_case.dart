import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/jobs_repository_impl.dart';
import '../repositories/jobs_repository.dart';

final unsaveJobUseCaseProvider = Provider<UnsaveJobUseCase>((ref) {
  return UnsaveJobUseCase(ref.watch(jobsRepositoryProvider));
});

final class UnsaveJobUseCase {
  const UnsaveJobUseCase(this._repository);

  final JobsRepository _repository;

  Future<void> call(String id) {
    return _repository.unsaveJob(id);
  }
}
