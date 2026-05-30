import '../../domain/entities/resume_job_preferences.dart';

final class ResumeJobPreferencesDto {
  const ResumeJobPreferencesDto({
    required this.jobtype,
    required this.field,
    required this.location,
    this.min,
    this.max,
    required this.remote,
  });

  final String jobtype;
  final String field;
  final String location;
  final int? min;
  final int? max;
  final bool remote;

  factory ResumeJobPreferencesDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    return ResumeJobPreferencesDto(
      jobtype: _string(map['jobtype'] ?? map['jobType']),
      field: _string(map['field']),
      location: _string(map['location']),
      min: _int(map['min'] ?? map['salaryMin']),
      max: _int(map['max'] ?? map['salaryMax']),
      remote: map['remote'] == true,
    );
  }

  factory ResumeJobPreferencesDto.fromEntity(ResumeJobPreferences value) {
    return ResumeJobPreferencesDto(
      jobtype: value.jobtype,
      field: value.field,
      location: value.location,
      min: value.min,
      max: value.max,
      remote: value.remote,
    );
  }

  ResumeJobPreferences toDomain() {
    return ResumeJobPreferences(
      jobtype: jobtype,
      field: field,
      location: location,
      min: min,
      max: max,
      remote: remote,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jobtype': jobtype,
      'field': field,
      'location': location,
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      'remote': remote,
    };
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';

  static int? _int(Object? value) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '');
  }
}
