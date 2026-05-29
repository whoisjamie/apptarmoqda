enum AuthStatus {
  unknown,
  unauthenticated,
  otpSent,
  otpVerified,
  authenticated,
  accountCreatedNeedsSignIn,
  forgotOtpSent,
  forgotOtpVerified,
  passwordReset,
}

final class AuthState {
  const AuthState({
    this.isLoading = false,
    this.errorMessage,
    this.phone = '',
    this.otpVerified = false,
    this.isAuthenticated = false,
    this.status = AuthStatus.unknown,
    this.isUsernameAvailable,
    this.successMessage,
  });

  final bool isLoading;
  final String? errorMessage;
  final String phone;
  final bool otpVerified;
  final bool isAuthenticated;
  final AuthStatus status;
  final bool? isUsernameAvailable;
  final String? successMessage;

  AuthState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    String? phone,
    bool? otpVerified,
    bool? isAuthenticated,
    AuthStatus? status,
    bool? isUsernameAvailable,
    bool clearUsernameAvailability = false,
    String? successMessage,
    bool clearSuccess = false,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      phone: phone ?? this.phone,
      otpVerified: otpVerified ?? this.otpVerified,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      status: status ?? this.status,
      isUsernameAvailable: clearUsernameAvailability
          ? null
          : isUsernameAvailable ?? this.isUsernameAvailable,
      successMessage: clearSuccess
          ? null
          : successMessage ?? this.successMessage,
    );
  }
}
