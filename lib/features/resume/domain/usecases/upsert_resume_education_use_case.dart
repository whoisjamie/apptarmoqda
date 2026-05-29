import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../entities/resume_education.dart';
import '../repositories/resume_repository.dart';

final upsertResumeEducationUseCaseProvider =
    Provider<UpsertResumeEducationUseCase>((ref) {
      return UpsertResumeEducationUseCase(ref.watch(resumeRepositoryProvider));
    });

final class UpsertResumeEducationUseCase {
  const UpsertResumeEducationUseCase(this._repository);

  final ResumeRepository _repository;

  Future<ResumeEducation> call(ResumeEducation education) {
    return _repository.upsertEducation(education);
  }
}
