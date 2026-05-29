import '../../domain/entities/job_search_result.dart';
import 'job_dto.dart';

final class JobSearchResponseDto {
  const JobSearchResponseDto({
    required this.jobs,
    required this.total,
    required this.page,
    required this.pages,
  });

  final List<JobDto> jobs;
  final int total;
  final int page;
  final int pages;

  factory JobSearchResponseDto.fromJson(Map<String, dynamic> json) {
    final jobsJson = json['jobs'];
    final jobs = jobsJson is List
        ? jobsJson
              .whereType<Map<String, dynamic>>()
              .map(JobDto.fromJson)
              .toList()
        : const <JobDto>[];

    return JobSearchResponseDto(
      jobs: jobs,
      total: _int(json['total'], fallback: jobs.length),
      page: _int(json['page'], fallback: 1),
      pages: _int(json['pages'], fallback: 1),
    );
  }

  JobSearchResult toDomain() {
    return JobSearchResult(
      jobs: jobs.map((job) => job.toDomain()).toList(),
      total: total,
      page: page,
      pages: pages,
    );
  }

  static int _int(Object? value, {int fallback = 0}) {
    if (value is int) {
      return value;
    }
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
