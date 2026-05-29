import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../models/resume_basics_dto.dart';
import '../models/resume_contact_dto.dart';
import '../models/resume_dto.dart';
import '../models/resume_education_dto.dart';
import '../models/resume_experience_dto.dart';
import '../models/resume_job_preferences_dto.dart';
import '../models/resume_skills_dto.dart';
import '../models/upload_response_dto.dart';

final resumeRemoteDataSourceProvider = Provider<ResumeRemoteDataSource>((ref) {
  return ResumeRemoteDataSource(ref.watch(apiClientProvider));
});

final class ResumeRemoteDataSource {
  const ResumeRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<ResumeDto> getResume() async {
    final profile = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.profile.me,
      decoder: _mapOrEmpty,
    );
    final resume = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.resume.me,
      decoder: _mapOrEmpty,
    );

    return ResumeDto.fromJson(
      resumeJson: resume ?? const {},
      profileJson: profile ?? const {},
    );
  }

  Future<ResumeBasicsDto> updateBasics(
    String resumeId,
    ResumeBasicsDto basics,
  ) async {
    final payload = basics.toJson(resumeId);
    final data = await _apiClient.put<Map<String, dynamic>>(
      ApiEndpoints.resume.basics,
      data: payload,
      decoder: _mapOrEmpty,
    );
    return ResumeBasicsDto.fromJson(_updatedData(data, 'basics', payload));
  }

  Future<ResumeContactDto> updateContact(ResumeContactDto contact) async {
    final payload = contact.toJson();
    final data = await _apiClient.put<Map<String, dynamic>>(
      ApiEndpoints.resume.contact,
      data: payload,
      decoder: _mapOrEmpty,
    );
    return ResumeContactDto.fromJson(_updatedData(data, 'contact', payload));
  }

  Future<ResumeExperienceDto> upsertExperience(
    ResumeExperienceDto experience,
  ) async {
    final payload = experience.toJson();
    final data = await _apiClient.put<Map<String, dynamic>>(
      ApiEndpoints.resume.experience,
      data: payload,
      decoder: _mapOrEmpty,
    );
    return ResumeExperienceDto.fromJson(
      _updatedData(data, 'experience', payload),
    );
  }

  Future<void> deleteExperience(int oneBasedIndex) async {
    await _apiClient.delete<Object?>(
      ApiEndpoints.resume.deleteExperience(oneBasedIndex),
    );
  }

  Future<ResumeEducationDto> upsertEducation(
    ResumeEducationDto education,
  ) async {
    final payload = education.toJson();
    final data = await _apiClient.put<Map<String, dynamic>>(
      ApiEndpoints.resume.education,
      data: payload,
      decoder: _mapOrEmpty,
    );
    return ResumeEducationDto.fromJson(
      _updatedData(data, 'education', payload),
    );
  }

  Future<void> deleteEducation(int oneBasedIndex) async {
    await _apiClient.delete<Object?>(
      ApiEndpoints.resume.deleteEducation(oneBasedIndex),
    );
  }

  Future<ResumeSkillsDto> updateSkills(ResumeSkillsDto skills) async {
    final payload = skills.toJson();
    final data = await _apiClient.put<Map<String, dynamic>>(
      ApiEndpoints.resume.skills,
      data: payload,
      decoder: _mapOrEmpty,
    );
    return ResumeSkillsDto.fromJson(_updatedData(data, 'skills', payload));
  }

  Future<ResumeJobPreferencesDto> updateJobPreferences(
    ResumeJobPreferencesDto preferences,
  ) async {
    final payload = preferences.toJson();
    final data = await _apiClient.put<Map<String, dynamic>>(
      ApiEndpoints.resume.jobPreferences,
      data: payload,
      decoder: _mapOrEmpty,
    );
    return ResumeJobPreferencesDto.fromJson(
      _updatedData(data, 'jobPref', payload),
    );
  }

  Future<UploadResponseDto> uploadAvatar({
    required String filePath,
    required String fileName,
  }) async {
    final data = await _apiClient.upload<Map<String, dynamic>>(
      ApiEndpoints.uploads.avatar,
      filePath: filePath,
      fileName: fileName,
      decoder: _mapOrEmpty,
    );
    return UploadResponseDto.fromJson(data);
  }

  Future<UploadResponseDto> uploadResumeFile({
    required String filePath,
    required String fileName,
  }) async {
    final data = await _apiClient.upload<Map<String, dynamic>>(
      ApiEndpoints.uploads.resume,
      filePath: filePath,
      fileName: fileName,
      decoder: _mapOrEmpty,
    );
    return UploadResponseDto.fromJson(data);
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) {
      return json;
    }
    return const {};
  }

  static Object _updatedData(
    Map<String, dynamic>? data,
    String key,
    Map<String, dynamic> fallback,
  ) {
    final value = data?[key];
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (data != null && data.isNotEmpty) {
      return data;
    }
    return fallback;
  }
}
