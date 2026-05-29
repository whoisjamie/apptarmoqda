import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/saved_jobs_repository_impl.dart';
import '../repositories/saved_jobs_repository.dart';

final removeSavedJobUseCaseProvider = Provider<RemoveSavedJobUseCase>((ref) {
  return RemoveSavedJobUseCase(ref.watch(savedJobsRepositoryProvider));
});

final class RemoveSavedJobUseCase {
  const RemoveSavedJobUseCase(this._repository);

  final SavedJobsRepository _repository;

  Future<void> call(String id) {
    return _repository.removeSavedJob(id);
  }
}
