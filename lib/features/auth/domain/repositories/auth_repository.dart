import '../entities/auth_session.dart';

abstract interface class AuthRepository {
  Future<void> sendSignupOtp({required String phone});

  Future<AuthSession?> verifySignupOtp({
    required String phone,
    required String otp,
  });

  Future<AuthSession?> createAccount({
    required String phone,
    required String username,
    required String password,
    String? firstName,
    String? lastName,
  });

  Future<AuthSession> signIn({required String phone, required String password});

  Future<void> sendForgotOtp({required String phone});

  Future<void> verifyForgotOtp({required String phone, required String otp});

  Future<void> resetPassword({required String phone, required String password});

  Future<bool> checkUsername(String username);

  Future<bool> checkPhone(String phone);

  Future<AuthSession?> restoreSession();

  Future<void> signOut();
}
