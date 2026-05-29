import '../../domain/entities/company.dart';

final class CompaniesState {
  const CompaniesState({
    this.isLoading = false,
    this.errorMessage,
    this.companies = const [],
    this.total = 0,
    this.search = '',
  });

  final bool isLoading;
  final String? errorMessage;
  final List<Company> companies;
  final int total;
  final String search;

  CompaniesState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    List<Company>? companies,
    int? total,
    String? search,
  }) {
    return CompaniesState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      companies: companies ?? this.companies,
      total: total ?? this.total,
      search: search ?? this.search,
    );
  }
}
