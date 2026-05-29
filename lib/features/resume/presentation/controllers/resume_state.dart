import '../../domain/entities/resume.dart';

final class ResumeState {
  const ResumeState({
    this.isLoading = false,
    this.isSaving = false,
    this.isUploadingAvatar = false,
    this.isUploadingResume = false,
    this.errorMessage,
    this.successMessage,
    this.resume,
  });

  final bool isLoading;
  final bool isSaving;
  final bool isUploadingAvatar;
  final bool isUploadingResume;
  final String? errorMessage;
  final String? successMessage;
  final Resume? resume;

  ResumeState copyWith({
    bool? isLoading,
    bool? isSaving,
    bool? isUploadingAvatar,
    bool? isUploadingResume,
    String? errorMessage,
    bool clearError = false,
    String? successMessage,
    bool clearSuccess = false,
    Resume? resume,
  }) {
    return ResumeState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isUploadingAvatar: isUploadingAvatar ?? this.isUploadingAvatar,
      isUploadingResume: isUploadingResume ?? this.isUploadingResume,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      successMessage: clearSuccess
          ? null
          : successMessage ?? this.successMessage,
      resume: resume ?? this.resume,
    );
  }
}
