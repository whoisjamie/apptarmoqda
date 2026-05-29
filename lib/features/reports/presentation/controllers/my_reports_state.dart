import '../../domain/entities/report.dart';

final class MyReportsState {
  const MyReportsState({
    this.isLoading = false,
    this.errorMessage,
    this.reports = const [],
  });

  final bool isLoading;
  final String? errorMessage;
  final List<Report> reports;

  MyReportsState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    List<Report>? reports,
  }) {
    return MyReportsState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      reports: reports ?? this.reports,
    );
  }
}
