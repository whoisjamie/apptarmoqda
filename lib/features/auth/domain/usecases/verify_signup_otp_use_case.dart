import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

final verifySignupOtpUseCaseProvider = Provider<VerifySignupOtpUseCase>((ref) {
  return VerifySignupOtpUseCase(ref.watch(authRepositoryProvider));
});

final class VerifySignupOtpUseCase {
  const VerifySignupOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthSession?> call({required String phone, required String otp}) {
    return _repository.verifySignupOtp(phone: phone, otp: otp);
  }
}
