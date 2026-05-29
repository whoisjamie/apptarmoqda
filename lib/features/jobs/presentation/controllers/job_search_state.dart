import '../../domain/entities/job.dart';
import '../../domain/entities/job_search_query.dart';

final class JobSearchState {
  const JobSearchState({
    this.isLoading = false,
    this.errorMessage,
    this.jobs = const [],
    this.query = const JobSearchQuery(),
    this.total = 0,
    this.page = 1,
    this.pages = 1,
    this.savingJobIds = const {},
  });

  final bool isLoading;
  final String? errorMessage;
  final List<Job> jobs;
  final JobSearchQuery query;
  final int total;
  final int page;
  final int pages;
  final Set<String> savingJobIds;

  bool get isEmpty => !isLoading && jobs.isEmpty && errorMessage == null;

  JobSearchState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    List<Job>? jobs,
    JobSearchQuery? query,
    int? total,
    int? page,
    int? pages,
    Set<String>? savingJobIds,
  }) {
    return JobSearchState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      jobs: jobs ?? this.jobs,
      query: query ?? this.query,
      total: total ?? this.total,
      page: page ?? this.page,
      pages: pages ?? this.pages,
      savingJobIds: savingJobIds ?? this.savingJobIds,
    );
  }
}
