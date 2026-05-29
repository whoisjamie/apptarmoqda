import '../../../jobs/domain/entities/job.dart';
import '../entities/company.dart';

abstract interface class CompaniesRepository {
  Future<({List<Company> companies, int total})> searchCompanies({
    String? search,
    int page = 1,
    int limit = 40,
  });

  Future<Company> getCompanyProfile(String id);

  Future<List<Job>> getCompanyJobs({
    required String id,
    int page = 1,
    int limit = 20,
  });
}
