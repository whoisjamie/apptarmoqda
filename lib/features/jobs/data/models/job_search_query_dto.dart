import '../../domain/entities/job_search_query.dart';

final class JobSearchQueryDto {
  const JobSearchQueryDto(this.query);

  final JobSearchQuery query;

  Map<String, dynamic> toQueryParameters() {
    return {
      if (query.search != null && query.search!.trim().isNotEmpty)
        'search': query.search!.trim(),
      if (query.type != null) 'type': query.type,
      if (query.location != null) 'location': query.location,
      if (query.region != null) 'region': query.region,
      if (query.field != null) 'field': query.field,
      if (query.experienceLevel != null)
        'experienceLevel': query.experienceLevel,
      if (query.salaryMin != null) 'salaryMin': query.salaryMin,
      if (query.salaryMax != null) 'salaryMax': query.salaryMax,
      'page': query.page,
      'limit': query.limit,
    };
  }
}
