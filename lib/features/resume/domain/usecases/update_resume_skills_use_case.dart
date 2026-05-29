import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../entities/resume_skills.dart';
import '../repositories/resume_repository.dart';

final updateResumeSkillsUseCaseProvider = Provider<UpdateResumeSkillsUseCase>((
  ref,
) {
  return UpdateResumeSkillsUseCase(ref.watch(resumeRepositoryProvider));
});

final class UpdateResumeSkillsUseCase {
  const UpdateResumeSkillsUseCase(this._repository);

  final ResumeRepository _repository;

  Future<ResumeSkills> call(ResumeSkills skills) {
    return _repository.updateSkills(skills);
  }
}
