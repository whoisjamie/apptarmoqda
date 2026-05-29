import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../jobs/domain/entities/job.dart';
import '../../data/repositories/companies_repository_impl.dart';
import '../repositories/companies_repository.dart';

final getCompanyJobsUseCaseProvider = Provider<GetCompanyJobsUseCase>((ref) {
  return GetCompanyJobsUseCase(ref.watch(companiesRepositoryProvider));
});

final class GetCompanyJobsUseCase {
  const GetCompanyJobsUseCase(this._repository);

  final CompaniesRepository _repository;

  Future<List<Job>> call({required String id, int page = 1, int limit = 20}) {
    return _repository.getCompanyJobs(id: id, page: page, limit: limit);
  }
}
