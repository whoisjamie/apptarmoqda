import '../../domain/entities/application.dart';
import '../../domain/entities/application_stage.dart';
import '../../domain/entities/interview.dart';

final class ApplicationsState {
  const ApplicationsState({
    this.isLoading = false,
    this.isLoadingInterviews = false,
    this.errorMessage,
    this.interviewsErrorMessage,
    this.applications = const [],
    this.interviews = const [],
    this.total = 0,
    this.selectedStage,
  });

  final bool isLoading;
  final bool isLoadingInterviews;
  final String? errorMessage;
  final String? interviewsErrorMessage;
  final List<CandidateApplication> applications;
  final List<Interview> interviews;
  final int total;
  final ApplicationStage? selectedStage;

  ApplicationsState copyWith({
    bool? isLoading,
    bool? isLoadingInterviews,
    String? errorMessage,
    bool clearError = false,
    String? interviewsErrorMessage,
    bool clearInterviewsError = false,
    List<CandidateApplication>? applications,
    List<Interview>? interviews,
    int? total,
    ApplicationStage? selectedStage,
    bool clearStage = false,
  }) {
    return ApplicationsState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingInterviews: isLoadingInterviews ?? this.isLoadingInterviews,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      interviewsErrorMessage: clearInterviewsError
          ? null
          : interviewsErrorMessage ?? this.interviewsErrorMessage,
      applications: applications ?? this.applications,
      interviews: interviews ?? this.interviews,
      total: total ?? this.total,
      selectedStage: clearStage ? null : selectedStage ?? this.selectedStage,
    );
  }
}
