import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

final createAccountUseCaseProvider = Provider<CreateAccountUseCase>((ref) {
  return CreateAccountUseCase(ref.watch(authRepositoryProvider));
});

final class CreateAccountUseCase {
  const CreateAccountUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthSession?> call({
    required String phone,
    required String username,
    required String password,
    String? firstName,
    String? lastName,
  }) {
    return _repository.createAccount(
      phone: phone,
      username: username,
      password: password,
      firstName: firstName,
      lastName: lastName,
    );
  }
}
