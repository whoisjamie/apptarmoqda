import '../../../jobs/domain/entities/job.dart';
import '../../domain/entities/application.dart';

final class ApplyState {
  const ApplyState({
    this.isLoading = false,
    this.isSubmitting = false,
    this.errorMessage,
    this.job,
    this.submittedApplication,
  });

  final bool isLoading;
  final bool isSubmitting;
  final String? errorMessage;
  final Job? job;
  final CandidateApplication? submittedApplication;

  ApplyState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    String? errorMessage,
    bool clearError = false,
    Job? job,
    CandidateApplication? submittedApplication,
  }) {
    return ApplyState(
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      job: job ?? this.job,
      submittedApplication: submittedApplication ?? this.submittedApplication,
    );
  }
}
