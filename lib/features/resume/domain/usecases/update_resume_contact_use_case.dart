import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/resume_repository_impl.dart';
import '../entities/resume_contact.dart';
import '../repositories/resume_repository.dart';

final updateResumeContactUseCaseProvider = Provider<UpdateResumeContactUseCase>(
  (ref) {
    return UpdateResumeContactUseCase(ref.watch(resumeRepositoryProvider));
  },
);

final class UpdateResumeContactUseCase {
  const UpdateResumeContactUseCase(this._repository);

  final ResumeRepository _repository;

  Future<ResumeContact> call(ResumeContact contact) {
    return _repository.updateContact(contact);
  }
}
