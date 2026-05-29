import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../repositories/resume_repository.dart';

final deleteResumeExperienceUseCaseProvider =
    Provider<DeleteResumeExperienceUseCase>((ref) {
      return DeleteResumeExperienceUseCase(ref.watch(resumeRepositoryProvider));
    });

final class DeleteResumeExperienceUseCase {
  const DeleteResumeExperienceUseCase(this._repository);

  final ResumeRepository _repository;

  Future<void> call(int oneBasedIndex) {
    return _repository.deleteExperience(oneBasedIndex);
  }
}
