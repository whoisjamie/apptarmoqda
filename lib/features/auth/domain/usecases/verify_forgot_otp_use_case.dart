import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../repositories/auth_repository.dart';

final verifyForgotOtpUseCaseProvider = Provider<VerifyForgotOtpUseCase>((ref) {
  return VerifyForgotOtpUseCase(ref.watch(authRepositoryProvider));
});

final class VerifyForgotOtpUseCase {
  const VerifyForgotOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({required String phone, required String otp}) {
    return _repository.verifyForgotOtp(phone: phone, otp: otp);
  }
}
