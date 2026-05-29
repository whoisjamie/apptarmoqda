import '../../../jobs/data/models/job_dto.dart';
import '../../../jobs/domain/entities/job.dart';

final class CompanyJobsResponseDto {
  const CompanyJobsResponseDto({required this.jobs});

  final List<JobDto> jobs;

  factory CompanyJobsResponseDto.fromJson(Map<String, dynamic> json) {
    final items = json['jobs'];
    return CompanyJobsResponseDto(
      jobs: items is List
          ? items
                .whereType<Map<String, dynamic>>()
                .map(JobDto.fromJson)
                .toList()
          : const <JobDto>[],
    );
  }

  List<Job> toDomainList() {
    return jobs.map((job) => job.toDomain()).toList();
  }
}
