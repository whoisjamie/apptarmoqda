import '../../../jobs/domain/entities/job.dart';

final class SavedJobsState {
  const SavedJobsState({
    this.isLoading = false,
    this.errorMessage,
    this.jobs = const [],
    this.total = 0,
    this.removingJobId,
    this.actionErrorMessage,
  });

  final bool isLoading;
  final String? errorMessage;
  final List<Job> jobs;
  final int total;
  final String? removingJobId;
  final String? actionErrorMessage;

  SavedJobsState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    List<Job>? jobs,
    int? total,
    String? removingJobId,
    bool clearRemovingJob = false,
    String? actionErrorMessage,
    bool clearActionError = false,
  }) {
    return SavedJobsState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      jobs: jobs ?? this.jobs,
      total: total ?? this.total,
      removingJobId: clearRemovingJob
          ? null
          : removingJobId ?? this.removingJobId,
      actionErrorMessage: clearActionError
          ? null
          : actionErrorMessage ?? this.actionErrorMessage,
    );
  }
}
