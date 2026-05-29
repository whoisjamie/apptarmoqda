import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../repositories/auth_repository.dart';

final sendSignupOtpUseCaseProvider = Provider<SendSignupOtpUseCase>((ref) {
  return SendSignupOtpUseCase(ref.watch(authRepositoryProvider));
});

final class SendSignupOtpUseCase {
  const SendSignupOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({required String phone}) {
    return _repository.sendSignupOtp(phone: phone);
  }
}
