import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/companies_repository_impl.dart';
import '../entities/company.dart';
import '../repositories/companies_repository.dart';

final getCompanyProfileUseCaseProvider = Provider<GetCompanyProfileUseCase>((
  ref,
) {
  return GetCompanyProfileUseCase(ref.watch(companiesRepositoryProvider));
});

final class GetCompanyProfileUseCase {
  const GetCompanyProfileUseCase(this._repository);

  final CompaniesRepository _repository;

  Future<Company> call(String id) {
    return _repository.getCompanyProfile(id);
  }
}
