import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/features/jobs/data/models/job_dto.dart';
import 'package:tarmoqda_candidate/features/jobs/data/models/job_search_query_dto.dart';
import 'package:tarmoqda_candidate/features/jobs/domain/entities/job_search_query.dart';

void main() {
  group('JobSearchQueryDto', () {
    test('serializes supported API filters only', () {
      final dto = JobSearchQueryDto(
        const JobSearchQuery(
          search: 'android',
          type: 'fulltime',
          location: 'hybrid',
          region: 1,
          field: 2,
          experienceLevel: 'mid',
          salaryMin: 8000000,
          salaryMax: 14000000,
          page: 2,
          limit: 40,
        ),
      );

      expect(dto.toQueryParameters(), {
        'search': 'android',
        'type': 'fulltime',
        'location': 'hybrid',
        'region': 1,
        'field': 2,
        'experienceLevel': 'mid',
        'salaryMin': 8000000,
        'salaryMax': 14000000,
        'page': 2,
        'limit': 40,
      });
    });
  });

  group('JobDto', () {
    test('defensively parses core job fields and salary range', () {
      final dto = JobDto.fromJson({
        '_id': 'job-1',
        'title': 'Android Developer',
        'description': 'Build candidate app features',
        'salaryMin': 8000000,
        'salaryMax': 14000000,
        'location': 'hybrid',
        'type': 'fulltime',
        'experienceLevel': 'mid',
        'region': {'name': 'Toshkent'},
        'company': {
          '_id': 'company-1',
          'name': 'Uzum Market',
          'verified': true,
        },
      });

      final job = dto.toDomain();

      expect(job.id, 'job-1');
      expect(job.title, 'Android Developer');
      expect(job.company.name, 'Uzum Market');
      expect(job.company.isVerified, isTrue);
      expect(job.salaryLabel, '8 000 000–14 000 000 so‘m');
      expect(job.locationLabel, 'Toshkent');
      expect(job.workLocationLabel, 'Hybrid');
      expect(job.typeLabel, 'To‘liq stavka');
      expect(job.experienceLabel, 'Middle');
    });

    test('uses safe defaults for missing optional fields', () {
      final job = JobDto.fromJson({'id': 'job-2'}).toDomain();

      expect(job.id, 'job-2');
      expect(job.title, 'Nomsiz vakansiya');
      expect(job.company.name, 'Noma’lum kompaniya');
      expect(job.salaryLabel, 'Maosh ko‘rsatilmagan');
      expect(job.locationLabel, 'Joylashuv ko‘rsatilmagan');
    });
  });
}
