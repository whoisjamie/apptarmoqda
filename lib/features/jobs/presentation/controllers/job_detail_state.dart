import '../../domain/entities/job.dart';

final class JobDetailState {
  const JobDetailState({
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
    this.job,
  });

  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final Job? job;

  JobDetailState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    bool clearError = false,
    Job? job,
  }) {
    return JobDetailState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      job: job ?? this.job,
    );
  }
}
