import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../repositories/auth_repository.dart';

final checkUsernameUseCaseProvider = Provider<CheckUsernameUseCase>((ref) {
  return CheckUsernameUseCase(ref.watch(authRepositoryProvider));
});

final class CheckUsernameUseCase {
  const CheckUsernameUseCase(this._repository);

  final AuthRepository _repository;

  Future<bool> call(String username) {
    return _repository.checkUsername(username);
  }
}
