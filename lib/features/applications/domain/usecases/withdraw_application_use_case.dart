import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/applications_repository_impl.dart';
import '../repositories/applications_repository.dart';

final withdrawApplicationUseCaseProvider = Provider<WithdrawApplicationUseCase>(
  (ref) {
    return WithdrawApplicationUseCase(
      ref.watch(applicationsRepositoryProvider),
    );
  },
);

final class WithdrawApplicationUseCase {
  const WithdrawApplicationUseCase(this._repository);

  final ApplicationsRepository _repository;

  Future<void> call(String id) {
    return _repository.withdrawApplication(id);
  }
}
