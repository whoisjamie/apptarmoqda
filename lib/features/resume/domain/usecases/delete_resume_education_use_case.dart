import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../repositories/resume_repository.dart';

final deleteResumeEducationUseCaseProvider =
    Provider<DeleteResumeEducationUseCase>((ref) {
      return DeleteResumeEducationUseCase(ref.watch(resumeRepositoryProvider));
    });

final class DeleteResumeEducationUseCase {
  const DeleteResumeEducationUseCase(this._repository);

  final ResumeRepository _repository;

  Future<void> call(int oneBasedIndex) {
    return _repository.deleteEducation(oneBasedIndex);
  }
}
