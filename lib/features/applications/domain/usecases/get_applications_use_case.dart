import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/applications_repository_impl.dart';
import '../entities/application.dart';
import '../entities/application_stage.dart';
import '../repositories/applications_repository.dart';

final getApplicationsUseCaseProvider = Provider<GetApplicationsUseCase>((ref) {
  return GetApplicationsUseCase(ref.watch(applicationsRepositoryProvider));
});

final class GetApplicationsUseCase {
  const GetApplicationsUseCase(this._repository);

  final ApplicationsRepository _repository;

  Future<({List<CandidateApplication> applications, int total})> call({
    ApplicationStage? stage,
    int page = 1,
    int limit = 20,
  }) {
    return _repository.getApplications(stage: stage, page: page, limit: limit);
  }
}
