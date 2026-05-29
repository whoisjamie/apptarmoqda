import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/applications_repository_impl.dart';
import '../entities/application_detail.dart';
import '../repositories/applications_repository.dart';

final getApplicationDetailUseCaseProvider =
    Provider<GetApplicationDetailUseCase>((ref) {
      return GetApplicationDetailUseCase(
        ref.watch(applicationsRepositoryProvider),
      );
    });

final class GetApplicationDetailUseCase {
  const GetApplicationDetailUseCase(this._repository);

  final ApplicationsRepository _repository;

  Future<ApplicationDetail> call(String id) {
    return _repository.getApplicationDetail(id);
  }
}
