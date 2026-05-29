import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../entities/resume_job_preferences.dart';
import '../repositories/resume_repository.dart';

final updateJobPreferencesUseCaseProvider =
    Provider<UpdateJobPreferencesUseCase>((ref) {
      return UpdateJobPreferencesUseCase(ref.watch(resumeRepositoryProvider));
    });

final class UpdateJobPreferencesUseCase {
  const UpdateJobPreferencesUseCase(this._repository);

  final ResumeRepository _repository;

  Future<ResumeJobPreferences> call(ResumeJobPreferences preferences) {
    return _repository.updateJobPreferences(preferences);
  }
}
