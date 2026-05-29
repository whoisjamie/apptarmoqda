import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/applications_repository_impl.dart';
import '../entities/application.dart';
import '../entities/application_answer.dart';
import '../repositories/applications_repository.dart';

final applyToJobUseCaseProvider = Provider<ApplyToJobUseCase>((ref) {
  return ApplyToJobUseCase(ref.watch(applicationsRepositoryProvider));
});

final class ApplyToJobUseCase {
  const ApplyToJobUseCase(this._repository);

  final ApplicationsRepository _repository;

  Future<CandidateApplication> call({
    required String postId,
    required List<ApplicationAnswer> answers,
  }) {
    return _repository.applyToJob(postId: postId, answers: answers);
  }
}
