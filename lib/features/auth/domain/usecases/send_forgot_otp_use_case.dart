import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../repositories/auth_repository.dart';

final sendForgotOtpUseCaseProvider = Provider<SendForgotOtpUseCase>((ref) {
  return SendForgotOtpUseCase(ref.watch(authRepositoryProvider));
});

final class SendForgotOtpUseCase {
  const SendForgotOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({required String phone}) {
    return _repository.sendForgotOtp(phone: phone);
  }
}
