import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../entities/resume_experience.dart';
import '../repositories/resume_repository.dart';

final upsertResumeExperienceUseCaseProvider =
    Provider<UpsertResumeExperienceUseCase>((ref) {
      return UpsertResumeExperienceUseCase(ref.watch(resumeRepositoryProvider));
    });

final class UpsertResumeExperienceUseCase {
  const UpsertResumeExperienceUseCase(this._repository);

  final ResumeRepository _repository;

  Future<ResumeExperience> call(ResumeExperience experience) {
    return _repository.upsertExperience(experience);
  }
}
