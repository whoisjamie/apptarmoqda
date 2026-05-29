import '../../domain/entities/application_detail.dart';

final class ApplicationDetailState {
  const ApplicationDetailState({
    this.isLoading = false,
    this.isWithdrawing = false,
    this.errorMessage,
    this.detail,
  });

  final bool isLoading;
  final bool isWithdrawing;
  final String? errorMessage;
  final ApplicationDetail? detail;

  ApplicationDetailState copyWith({
    bool? isLoading,
    bool? isWithdrawing,
    String? errorMessage,
    bool clearError = false,
    ApplicationDetail? detail,
  }) {
    return ApplicationDetailState(
      isLoading: isLoading ?? this.isLoading,
      isWithdrawing: isWithdrawing ?? this.isWithdrawing,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      detail: detail ?? this.detail,
    );
  }
}
