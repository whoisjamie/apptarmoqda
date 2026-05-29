import '../../../jobs/data/models/job_dto.dart';
import '../../domain/entities/application.dart';
import '../../domain/entities/application_stage.dart';

final class ApplicationDto {
  const ApplicationDto({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.companyName,
    required this.stage,
    required this.salaryLabel,
    required this.locationLabel,
    required this.appliedAt,
    required this.updatedAt,
  });

  final String id;
  final String jobId;
  final String jobTitle;
  final String companyName;
  final ApplicationStage stage;
  final String salaryLabel;
  final String locationLabel;
  final String appliedAt;
  final String updatedAt;

  factory ApplicationDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    final nestedJob = map['job'] ?? map['post'] ?? map['vacancy'];
    final parsedJob = nestedJob is Map<String, dynamic>
        ? JobDto.fromJson(nestedJob).toDomain()
        : null;

    return ApplicationDto(
      id: _string(map['_id'] ?? map['id'] ?? map['applicantId']),
      jobId: _string(
        map['postId'] ??
            map['jobId'] ??
            map['vacancyId'] ??
            (nestedJob is Map<String, dynamic>
                ? nestedJob['_id'] ?? nestedJob['id']
                : null),
      ),
      jobTitle: _string(
        map['jobTitle'] ?? map['title'],
        fallback: parsedJob?.title ?? 'Vakansiya',
      ),
      companyName: _string(
        map['companyName'] ?? map['company'],
        fallback: parsedJob?.company.name ?? 'Noma’lum kompaniya',
      ),
      stage: applicationStageFromString(map['stage']),
      salaryLabel: _string(
        map['salary'] ?? map['salaryLabel'],
        fallback: parsedJob?.salaryLabel ?? '',
      ),
      locationLabel: _string(
        map['location'] ?? map['region'],
        fallback: parsedJob?.locationLabel ?? '',
      ),
      appliedAt: _string(map['appliedAt'] ?? map['createdAt']),
      updatedAt: _string(map['updatedAt'] ?? map['lastUpdate']),
    );
  }

  CandidateApplication toDomain() {
    return CandidateApplication(
      id: id,
      jobId: jobId,
      jobTitle: jobTitle,
      companyName: companyName,
      stage: stage,
      salaryLabel: salaryLabel,
      locationLabel: locationLabel,
      appliedAt: appliedAt,
      updatedAt: updatedAt,
    );
  }

  static String _string(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim();
    if (text == null || text.isEmpty) return fallback;
    return text;
  }
}
