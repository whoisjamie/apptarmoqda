import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/applications_repository_impl.dart';
import '../entities/interview.dart';
import '../repositories/applications_repository.dart';

final getUpcomingInterviewsUseCaseProvider =
    Provider<GetUpcomingInterviewsUseCase>((ref) {
      return GetUpcomingInterviewsUseCase(
        ref.watch(applicationsRepositoryProvider),
      );
    });

final class GetUpcomingInterviewsUseCase {
  const GetUpcomingInterviewsUseCase(this._repository);

  final ApplicationsRepository _repository;

  Future<List<Interview>> call() {
    return _repository.getUpcomingInterviews();
  }
}
