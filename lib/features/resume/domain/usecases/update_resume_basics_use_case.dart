import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../entities/resume_basics.dart';
import '../repositories/resume_repository.dart';

final updateResumeBasicsUseCaseProvider = Provider<UpdateResumeBasicsUseCase>((
  ref,
) {
  return UpdateResumeBasicsUseCase(ref.watch(resumeRepositoryProvider));
});

final class UpdateResumeBasicsUseCase {
  const UpdateResumeBasicsUseCase(this._repository);

  final ResumeRepository _repository;

  Future<ResumeBasics> call(String resumeId, ResumeBasics basics) {
    return _repository.updateBasics(resumeId, basics);
  }
}
