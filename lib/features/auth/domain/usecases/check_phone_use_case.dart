import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../repositories/auth_repository.dart';

final checkPhoneUseCaseProvider = Provider<CheckPhoneUseCase>((ref) {
  return CheckPhoneUseCase(ref.watch(authRepositoryProvider));
});

final class CheckPhoneUseCase {
  const CheckPhoneUseCase(this._repository);

  final AuthRepository _repository;

  Future<bool> call(String phone) {
    return _repository.checkPhone(phone);
  }
}
