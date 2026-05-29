import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../../domain/entities/application_stage.dart';
import '../models/application_answer_dto.dart';
import '../models/application_dto.dart';
import '../models/application_detail_dto.dart';
import '../models/applications_response_dto.dart';
import '../models/interview_dto.dart';

final applicationsRemoteDataSourceProvider =
    Provider<ApplicationsRemoteDataSource>((ref) {
      return ApplicationsRemoteDataSource(ref.watch(apiClientProvider));
    });

final class ApplicationsRemoteDataSource {
  const ApplicationsRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<ApplicationDto> applyToJob({
    required String postId,
    required List<ApplicationAnswerDto> answers,
  }) async {
    final data = await _apiClient.post<Map<String, dynamic>>(
      ApiEndpoints.applications.apply(postId),
      data: {'answers': answers.map((answer) => answer.toJson()).toList()},
      decoder: _mapOrEmpty,
    );
    return ApplicationDto.fromJson(data?['applicant'] ?? data);
  }

  Future<ApplicationsResponseDto> getApplications({
    ApplicationStage? stage,
    int page = 1,
    int limit = 20,
  }) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.applications.list,
      queryParameters: {
        if (stage != null) 'stage': stage.value,
        'page': page,
        'limit': limit,
      },
      decoder: _mapOrEmpty,
    );
    return ApplicationsResponseDto.fromJson(data ?? const {});
  }

  Future<ApplicationDetailDto> getApplicationDetail(String id) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.applications.details(id),
      decoder: _mapOrEmpty,
    );
    return ApplicationDetailDto.fromJson(data ?? const {});
  }

  Future<void> withdrawApplication(String id) async {
    await _apiClient.delete<Object?>(ApiEndpoints.applications.withdraw(id));
  }

  Future<List<InterviewDto>> getUpcomingInterviews() async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.interviews.mine,
      decoder: _mapOrEmpty,
    );
    final items = data?['interviews'];
    return items is List ? items.map(InterviewDto.fromJson).toList() : const [];
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) return json;
    return const {};
  }
}
