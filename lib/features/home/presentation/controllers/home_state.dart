import '../../../jobs/domain/entities/job.dart';
import '../../domain/entities/home_dashboard.dart';

final class HomeState {
  const HomeState({
    this.isLoading = false,
    this.errorMessage,
    this.dashboard,
    this.recommendedJobs = const [],
    this.savingJobId,
    this.actionErrorMessage,
  });

  final bool isLoading;
  final String? errorMessage;
  final HomeDashboard? dashboard;
  final List<Job> recommendedJobs;
  final String? savingJobId;
  final String? actionErrorMessage;

  HomeState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    HomeDashboard? dashboard,
    List<Job>? recommendedJobs,
    String? savingJobId,
    bool clearSavingJob = false,
    String? actionErrorMessage,
    bool clearActionError = false,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      dashboard: dashboard ?? this.dashboard,
      recommendedJobs: recommendedJobs ?? this.recommendedJobs,
      savingJobId: clearSavingJob ? null : savingJobId ?? this.savingJobId,
      actionErrorMessage: clearActionError
          ? null
          : actionErrorMessage ?? this.actionErrorMessage,
    );
  }
}
