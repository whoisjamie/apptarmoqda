import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/resume.dart';
import '../../domain/entities/resume_basics.dart';
import '../../domain/entities/resume_contact.dart';
import '../../domain/entities/resume_education.dart';
import '../../domain/entities/resume_experience.dart';
import '../../domain/entities/resume_job_preferences.dart';
import '../../domain/entities/resume_skills.dart';
import '../../domain/repositories/resume_repository.dart';
import '../datasources/resume_remote_data_source.dart';
import '../models/resume_basics_dto.dart';
import '../models/resume_contact_dto.dart';
import '../models/resume_education_dto.dart';
import '../models/resume_experience_dto.dart';
import '../models/resume_job_preferences_dto.dart';
import '../models/resume_skills_dto.dart';

final resumeRepositoryProvider = Provider<ResumeRepository>((ref) {
  return ResumeRepositoryImpl(ref.watch(resumeRemoteDataSourceProvider));
});

final class ResumeRepositoryImpl implements ResumeRepository {
  const ResumeRepositoryImpl(this._remoteDataSource);

  final ResumeRemoteDataSource _remoteDataSource;

  @override
  Future<Resume> getResume() async {
    final resume = await _remoteDataSource.getResume();
    return resume.toDomain();
  }

  @override
  Future<ResumeBasics> updateBasics(
    String resumeId,
    ResumeBasics basics,
  ) async {
    final updated = await _remoteDataSource.updateBasics(
      resumeId,
      ResumeBasicsDto.fromEntity(basics),
    );
    return updated.toDomain();
  }

  @override
  Future<ResumeContact> updateContact(ResumeContact contact) async {
    final updated = await _remoteDataSource.updateContact(
      ResumeContactDto.fromEntity(contact),
    );
    return updated.toDomain();
  }

  @override
  Future<ResumeExperience> upsertExperience(ResumeExperience experience) async {
    final updated = await _remoteDataSource.upsertExperience(
      ResumeExperienceDto.fromEntity(experience),
    );
    return updated.toDomain();
  }

  @override
  Future<void> deleteExperience(int oneBasedIndex) {
    return _remoteDataSource.deleteExperience(oneBasedIndex);
  }

  @override
  Future<ResumeEducation> upsertEducation(ResumeEducation education) async {
    final updated = await _remoteDataSource.upsertEducation(
      ResumeEducationDto.fromEntity(education),
    );
    return updated.toDomain();
  }

  @override
  Future<void> deleteEducation(int oneBasedIndex) {
    return _remoteDataSource.deleteEducation(oneBasedIndex);
  }

  @override
  Future<ResumeSkills> updateSkills(ResumeSkills skills) async {
    final updated = await _remoteDataSource.updateSkills(
      ResumeSkillsDto.fromEntity(skills),
    );
    return updated.toDomain();
  }

  @override
  Future<ResumeJobPreferences> updateJobPreferences(
    ResumeJobPreferences preferences,
  ) async {
    final updated = await _remoteDataSource.updateJobPreferences(
      ResumeJobPreferencesDto.fromEntity(preferences),
    );
    return updated.toDomain();
  }

  @override
  Future<String> uploadAvatar({
    required String filePath,
    required String fileName,
  }) async {
    final response = await _remoteDataSource.uploadAvatar(
      filePath: filePath,
      fileName: fileName,
    );
    return response.url;
  }

  @override
  Future<String> uploadResumeFile({
    required String filePath,
    required String fileName,
  }) async {
    final response = await _remoteDataSource.uploadResumeFile(
      filePath: filePath,
      fileName: fileName,
    );
    return response.url;
  }
}
