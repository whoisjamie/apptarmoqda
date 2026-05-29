import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/jobs_repository_impl.dart';
import '../repositories/jobs_repository.dart';

final saveJobUseCaseProvider = Provider<SaveJobUseCase>((ref) {
  return SaveJobUseCase(ref.watch(jobsRepositoryProvider));
});

final class SaveJobUseCase {
  const SaveJobUseCase(this._repository);

  final JobsRepository _repository;

  Future<void> call(String id) {
    return _repository.saveJob(id);
  }
}
