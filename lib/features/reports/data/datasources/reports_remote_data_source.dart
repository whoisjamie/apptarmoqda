import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../models/report_request_dto.dart';
import '../models/reports_response_dto.dart';

final reportsRemoteDataSourceProvider = Provider<ReportsRemoteDataSource>((
  ref,
) {
  return ReportsRemoteDataSource(ref.watch(apiClientProvider));
});

final class ReportsRemoteDataSource {
  const ReportsRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<void> submitReport(ReportRequestDto request) async {
    await _apiClient.post<Object?>(
      ApiEndpoints.reports.publicReport,
      data: request.toJson(),
    );
  }

  Future<ReportsResponseDto> getMyReports() async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.reports.mine,
      decoder: _mapOrEmpty,
    );
    return ReportsResponseDto.fromJson(data ?? const <String, dynamic>{});
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) return json;
    return const <String, dynamic>{};
  }
}
