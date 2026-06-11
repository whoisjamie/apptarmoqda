import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/utils/validators.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/check_phone_use_case.dart';
import '../../domain/usecases/check_username_use_case.dart';
import '../../domain/usecases/create_account_use_case.dart';
import '../../domain/usecases/reset_password_use_case.dart';
import '../../domain/usecases/send_forgot_otp_use_case.dart';
import '../../domain/usecases/send_signup_otp_use_case.dart';
import '../../domain/usecases/sign_in_use_case.dart';
import '../../domain/usecases/sign_out_use_case.dart';
import '../../domain/usecases/verify_forgot_otp_use_case.dart';
import '../../domain/usecases/verify_signup_otp_use_case.dart';
import 'auth_state.dart';

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) {
    return AuthController(
      repository: ref.watch(authRepositoryProvider),
      sendSignupOtpUseCase: ref.watch(sendSignupOtpUseCaseProvider),
      verifySignupOtpUseCase: ref.watch(verifySignupOtpUseCaseProvider),
      createAccountUseCase: ref.watch(createAccountUseCaseProvider),
      signInUseCase: ref.watch(signInUseCaseProvider),
      sendForgotOtpUseCase: ref.watch(sendForgotOtpUseCaseProvider),
      verifyForgotOtpUseCase: ref.watch(verifyForgotOtpUseCaseProvider),
      resetPasswordUseCase: ref.watch(resetPasswordUseCaseProvider),
      checkUsernameUseCase: ref.watch(checkUsernameUseCaseProvider),
      checkPhoneUseCase: ref.watch(checkPhoneUseCaseProvider),
      signOutUseCase: ref.watch(signOutUseCaseProvider),
    );
  },
);

final class AuthController extends StateNotifier<AuthState> {
  AuthController({
    required AuthRepository repository,
    required SendSignupOtpUseCase sendSignupOtpUseCase,
    required VerifySignupOtpUseCase verifySignupOtpUseCase,
    required CreateAccountUseCase createAccountUseCase,
    required SignInUseCase signInUseCase,
    required SendForgotOtpUseCase sendForgotOtpUseCase,
    required VerifyForgotOtpUseCase verifyForgotOtpUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required CheckUsernameUseCase checkUsernameUseCase,
    required CheckPhoneUseCase checkPhoneUseCase,
    required SignOutUseCase signOutUseCase,
  }) : _repository = repository,
       _sendSignupOtpUseCase = sendSignupOtpUseCase,
       _verifySignupOtpUseCase = verifySignupOtpUseCase,
       _createAccountUseCase = createAccountUseCase,
       _signInUseCase = signInUseCase,
       _sendForgotOtpUseCase = sendForgotOtpUseCase,
       _verifyForgotOtpUseCase = verifyForgotOtpUseCase,
       _resetPasswordUseCase = resetPasswordUseCase,
       _checkUsernameUseCase = checkUsernameUseCase,
       _checkPhoneUseCase = checkPhoneUseCase,
       _signOutUseCase = signOutUseCase,
       super(const AuthState()) {
    AppLogger.debug('Auth controller initialized');
    restoreSession();
  }

  final AuthRepository _repository;
  final SendSignupOtpUseCase _sendSignupOtpUseCase;
  final VerifySignupOtpUseCase _verifySignupOtpUseCase;
  final CreateAccountUseCase _createAccountUseCase;
  final SignInUseCase _signInUseCase;
  final SendForgotOtpUseCase _sendForgotOtpUseCase;
  final VerifyForgotOtpUseCase _verifyForgotOtpUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final CheckUsernameUseCase _checkUsernameUseCase;
  final CheckPhoneUseCase _checkPhoneUseCase;
  final SignOutUseCase _signOutUseCase;

  Future<void> restoreSession() async {
    AppLogger.debug('Auth restore session started');
    try {
      final session = await _repository.restoreSession();
      if (session == null) {
        AppLogger.debug('Auth restore session completed as guest');
        state = state.copyWith(
          status: AuthStatus.unauthenticated,
          isAuthenticated: false,
        );
        return;
      }

      state = state.copyWith(
        status: AuthStatus.authenticated,
        isAuthenticated: true,
      );
      AppLogger.debug('Auth restore session completed as authenticated');
    } catch (_) {
      AppLogger.warning('Auth restore session failed; clearing local tokens');
      try {
        await _repository.signOut();
      } catch (_) {
        // Fall back to an unauthenticated in-memory state if storage is unavailable.
      }
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isAuthenticated: false,
      );
    }
  }

  void setPhone(String value) {
    state = state.copyWith(
      phone: Validators.normalizeUzbekPhone(value),
      clearError: true,
      clearSuccess: true,
    );
  }

  Future<bool> sendSignupOtp({required String phone}) async {
    final normalizedPhone = Validators.normalizeUzbekPhone(phone);
    if (!Validators.isUzbekPhone(normalizedPhone)) {
      _setValidationError('Telefon raqamni to‘g‘ri kiriting.');
      return false;
    }

    return _runBool('sendSignupOtp', () async {
      await _sendSignupOtpUseCase(phone: normalizedPhone);
      state = state.copyWith(
        phone: normalizedPhone,
        status: AuthStatus.otpSent,
        successMessage: 'Tasdiqlash kodi yuborildi.',
      );
      return true;
    });
  }

  Future<bool> verifySignupOtp({required String otp}) async {
    if (!Validators.isUzbekPhone(state.phone)) {
      _setValidationError('Avval telefon raqamni kiriting.');
      return false;
    }
    if (!Validators.isOtp(otp)) {
      _setValidationError('6 xonali tasdiqlash kodini kiriting.');
      return false;
    }

    return _runBool('verifySignupOtp', () async {
      final session = await _verifySignupOtpUseCase(
        phone: state.phone,
        otp: otp,
      );
      _applySessionOrOtpVerified(session);
      return true;
    });
  }

  Future<bool> createAccount({
    required String username,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    if (!Validators.isUzbekPhone(state.phone)) {
      _setValidationError('Avval telefon raqamni tasdiqlang.');
      return false;
    }
    final trimmedUsername = username.trim();
    if (!Validators.isUsername(trimmedUsername)) {
      _setValidationError('Username kamida 3 ta belgi bo‘lishi kerak.');
      return false;
    }
    if (!Validators.isStrongEnoughPassword(password)) {
      _setValidationError('Parol kamida 8 ta belgidan iborat bo‘lishi kerak.');
      return false;
    }

    return _runBool('createAccount', () async {
      final session = await _createAccountUseCase(
        phone: state.phone,
        username: trimmedUsername,
        password: password,
        firstName: firstName?.trim(),
        lastName: lastName?.trim(),
      );

      if (session != null) {
        _applyAuthenticatedSession(session);
        return true;
      }

      state = state.copyWith(
        status: AuthStatus.accountCreatedNeedsSignIn,
        isAuthenticated: false,
        successMessage: 'Akkaunt yaratildi. Endi tizimga kiring.',
      );
      return true;
    });
  }

  Future<bool> signIn({required String phone, required String password}) async {
    final normalizedPhone = Validators.normalizeUzbekPhone(phone);
    if (!Validators.isUzbekPhone(normalizedPhone)) {
      _setValidationError('Telefon raqamni to‘g‘ri kiriting.');
      return false;
    }
    if (!Validators.isStrongEnoughPassword(password)) {
      _setValidationError('Parol kamida 8 ta belgidan iborat bo‘lishi kerak.');
      return false;
    }

    return _runBool('signIn', () async {
      final session = await _signInUseCase(
        phone: normalizedPhone,
        password: password,
      );
      state = state.copyWith(phone: normalizedPhone);
      _applyAuthenticatedSession(session);
      return true;
    });
  }

  Future<bool> sendForgotOtp({required String phone}) async {
    final normalizedPhone = Validators.normalizeUzbekPhone(phone);
    if (!Validators.isUzbekPhone(normalizedPhone)) {
      _setValidationError('Telefon raqamni to‘g‘ri kiriting.');
      return false;
    }

    return _runBool('sendForgotOtp', () async {
      await _sendForgotOtpUseCase(phone: normalizedPhone);
      state = state.copyWith(
        phone: normalizedPhone,
        status: AuthStatus.forgotOtpSent,
        successMessage: 'Parolni tiklash kodi yuborildi.',
      );
      return true;
    });
  }

  Future<bool> verifyForgotOtp({required String otp}) async {
    if (!Validators.isUzbekPhone(state.phone)) {
      _setValidationError('Avval telefon raqamni kiriting.');
      return false;
    }
    if (!Validators.isOtp(otp)) {
      _setValidationError('6 xonali tasdiqlash kodini kiriting.');
      return false;
    }

    return _runBool('verifyForgotOtp', () async {
      await _verifyForgotOtpUseCase(phone: state.phone, otp: otp);
      state = state.copyWith(
        status: AuthStatus.forgotOtpVerified,
        otpVerified: true,
        successMessage: 'Kod tasdiqlandi.',
      );
      return true;
    });
  }

  Future<bool> resetPassword({
    required String password,
    required String confirmation,
  }) async {
    if (!Validators.isUzbekPhone(state.phone)) {
      _setValidationError('Avval telefon raqamni tasdiqlang.');
      return false;
    }
    if (!Validators.isPasswordConfirmation(password, confirmation)) {
      _setValidationError('Parollar mos va kamida 8 ta belgi bo‘lishi kerak.');
      return false;
    }

    return _runBool('resetPassword', () async {
      await _resetPasswordUseCase(phone: state.phone, password: password);
      state = state.copyWith(
        status: AuthStatus.passwordReset,
        successMessage: 'Parol yangilandi. Endi tizimga kiring.',
      );
      return true;
    });
  }

  Future<bool> checkUsername(String username) async {
    final trimmedUsername = username.trim();
    if (!Validators.isUsername(trimmedUsername)) {
      state = state.copyWith(isUsernameAvailable: false);
      return false;
    }

    return _runBool('checkUsername', () async {
      final isAvailable = await _checkUsernameUseCase(trimmedUsername);
      state = state.copyWith(
        isUsernameAvailable: isAvailable,
        successMessage: isAvailable ? 'Username bo‘sh.' : null,
      );
      return isAvailable;
    }, useAvailabilityError: true);
  }

  Future<bool> checkPhone(String phone) async {
    final normalizedPhone = Validators.normalizeUzbekPhone(phone);
    if (!Validators.isUzbekPhone(normalizedPhone)) {
      _setValidationError('Telefon raqamni to‘g‘ri kiriting.');
      return false;
    }

    return _runBool('checkPhone', () => _checkPhoneUseCase(normalizedPhone));
  }

  Future<void> signOut() async {
    AppLogger.debug('Auth sign out started');
    state = state.copyWith(isLoading: true, clearError: true);
    await _signOutUseCase();
    state = const AuthState(status: AuthStatus.unauthenticated);
    AppLogger.debug('Auth sign out completed');
  }

  Future<bool> _runBool(
    String operation,
    Future<bool> Function() action, {
    bool useAvailabilityError = false,
  }) async {
    AppLogger.debug('Auth operation started', fields: {'operation': operation});
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearSuccess: true,
    );
    try {
      final result = await action();
      state = state.copyWith(isLoading: false);
      AppLogger.debug(
        'Auth operation completed',
        fields: {'operation': operation, 'result': result},
      );
      return result;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error, useAvailabilityError),
      );
      AppLogger.error(
        'Auth operation failed',
        fields: {
          'operation': operation,
          'errorType': error.runtimeType.toString(),
          'apiCode': error is ApiException ? error.code : null,
          'statusCode': error is ApiException ? error.statusCode : null,
        },
      );
      return false;
    }
  }

  void _applySessionOrOtpVerified(AuthSession? session) {
    if (session != null) {
      _applyAuthenticatedSession(session);
      return;
    }

    state = state.copyWith(
      otpVerified: true,
      status: AuthStatus.otpVerified,
      successMessage: 'Telefon raqam tasdiqlandi.',
    );
  }

  void _applyAuthenticatedSession(AuthSession session) {
    state = state.copyWith(
      isAuthenticated: true,
      status: AuthStatus.authenticated,
      successMessage: 'Tizimga muvaffaqiyatli kirdingiz.',
    );
    AppLogger.debug('Auth session applied');
  }

  void _setValidationError(String message) {
    state = state.copyWith(errorMessage: message, clearSuccess: true);
    AppLogger.warning('Auth validation failed', fields: {'message': message});
  }

  String _messageFor(Object error, bool useAvailabilityError) {
    if (useAvailabilityError && error is ApiException) {
      return 'Bu username band bo‘lishi mumkin.';
    }
    if (error is ApiException) {
      final statusCode = error.statusCode;
      if (statusCode == 400 || statusCode == 409 || statusCode == 422) {
        return error.message;
      }
      if (statusCode == 401) {
        return 'Telefon raqam yoki parol noto‘g‘ri.';
      }
      if (statusCode == 429) {
        return 'So‘rovlar ko‘payib ketdi. Birozdan keyin urinib ko‘ring.';
      }
      if (statusCode != null && statusCode >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    if (error is FormatException) {
      return 'Server javobi kutilgan formatda emas.';
    }
    return 'So‘rov bajarilmadi. Internet aloqasini tekshirib ko‘ring.';
  }
}
