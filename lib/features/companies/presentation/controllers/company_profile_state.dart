import '../../../jobs/domain/entities/job.dart';
import '../../domain/entities/company.dart';

final class CompanyProfileState {
  const CompanyProfileState({
    this.isLoading = false,
    this.errorMessage,
    this.company,
    this.jobs = const [],
  });

  final bool isLoading;
  final String? errorMessage;
  final Company? company;
  final List<Job> jobs;

  CompanyProfileState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    Company? company,
    List<Job>? jobs,
  }) {
    return CompanyProfileState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      company: company ?? this.company,
      jobs: jobs ?? this.jobs,
    );
  }
}
