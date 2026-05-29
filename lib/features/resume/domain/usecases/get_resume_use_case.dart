import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../entities/resume.dart';
import '../repositories/resume_repository.dart';

final getResumeUseCaseProvider = Provider<GetResumeUseCase>((ref) {
  return GetResumeUseCase(ref.watch(resumeRepositoryProvider));
});

final class GetResumeUseCase {
  const GetResumeUseCase(this._repository);

  final ResumeRepository _repository;

  Future<Resume> call() => _repository.getResume();
}
