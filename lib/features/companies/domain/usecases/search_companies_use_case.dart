import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/companies_repository_impl.dart';
import '../entities/company.dart';
import '../repositories/companies_repository.dart';

final searchCompaniesUseCaseProvider = Provider<SearchCompaniesUseCase>((ref) {
  return SearchCompaniesUseCase(ref.watch(companiesRepositoryProvider));
});

final class SearchCompaniesUseCase {
  const SearchCompaniesUseCase(this._repository);

  final CompaniesRepository _repository;

  Future<({List<Company> companies, int total})> call({
    String? search,
    int page = 1,
    int limit = 40,
  }) {
    return _repository.searchCompanies(
      search: search,
      page: page,
      limit: limit,
    );
  }
}
