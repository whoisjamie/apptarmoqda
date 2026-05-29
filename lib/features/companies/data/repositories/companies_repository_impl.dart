import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../jobs/domain/entities/job.dart';
import '../../domain/entities/company.dart';
import '../../domain/repositories/companies_repository.dart';
import '../datasources/companies_remote_data_source.dart';

final companiesRepositoryProvider = Provider<CompaniesRepository>((ref) {
  return CompaniesRepositoryImpl(ref.watch(companiesRemoteDataSourceProvider));
});

final class CompaniesRepositoryImpl implements CompaniesRepository {
  const CompaniesRepositoryImpl(this._remoteDataSource);

  final CompaniesRemoteDataSource _remoteDataSource;

  @override
  Future<({List<Company> companies, int total})> searchCompanies({
    String? search,
    int page = 1,
    int limit = 40,
  }) async {
    final response = await _remoteDataSource.searchCompanies(
      search: search,
      page: page,
      limit: limit,
    );
    return (companies: response.toDomainList(), total: response.total);
  }

  @override
  Future<Company> getCompanyProfile(String id) async {
    final dto = await _remoteDataSource.getCompanyProfile(id);
    return dto.toDomain();
  }

  @override
  Future<List<Job>> getCompanyJobs({
    required String id,
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _remoteDataSource.getCompanyJobs(
      id: id,
      page: page,
      limit: limit,
    );
    return response.toDomainList();
  }
}
