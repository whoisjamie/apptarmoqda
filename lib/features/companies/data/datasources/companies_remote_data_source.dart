import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../models/company_dto.dart';
import '../models/company_jobs_response_dto.dart';
import '../models/company_search_response_dto.dart';

final companiesRemoteDataSourceProvider = Provider<CompaniesRemoteDataSource>((
  ref,
) {
  return CompaniesRemoteDataSource(ref.watch(apiClientProvider));
});

final class CompaniesRemoteDataSource {
  const CompaniesRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<CompanySearchResponseDto> searchCompanies({
    String? search,
    int page = 1,
    int limit = 40,
  }) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.companies.search,
      queryParameters: {
        if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
        'page': page,
        'limit': limit,
      },
      decoder: _mapOrEmpty,
    );
    return CompanySearchResponseDto.fromJson(data ?? const <String, dynamic>{});
  }

  Future<CompanyDto> getCompanyProfile(String id) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.companies.profile(id),
      decoder: _mapOrEmpty,
    );
    return CompanyDto.fromJson(data);
  }

  Future<CompanyJobsResponseDto> getCompanyJobs({
    required String id,
    int page = 1,
    int limit = 20,
  }) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.companies.jobs(id),
      queryParameters: {'page': page, 'limit': limit},
      decoder: _mapOrEmpty,
    );
    return CompanyJobsResponseDto.fromJson(data ?? const <String, dynamic>{});
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) return json;
    return const <String, dynamic>{};
  }
}
