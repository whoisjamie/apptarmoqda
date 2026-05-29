import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/features/home/data/models/dashboard_dto.dart';
import 'package:tarmoqda_candidate/features/jobs/data/models/job_search_response_dto.dart';

void main() {
  group('DashboardDto', () {
    test('uses zero stats when dashboard stats are missing', () {
      final dashboard = DashboardDto.fromJson({}).toDomain();

      expect(dashboard.stats.applications, 0);
      expect(dashboard.stats.savedJobs, 0);
      expect(dashboard.stats.interviews, 0);
      expect(dashboard.recentActivity, isEmpty);
    });

    test('parses numeric and object stat counts defensively', () {
      final dashboard = DashboardDto.fromJson({
        'stats': {
          'applications': {'total': 4},
          'savedJobs': 7,
          'interviews': '2',
        },
        'recent': [
          {'title': 'Ariza', 'message': 'Uzum Market ko‘rib chiqmoqda'},
          'Suhbat vaqti belgilandi',
        ],
      }).toDomain();

      expect(dashboard.stats.applications, 4);
      expect(dashboard.stats.savedJobs, 7);
      expect(dashboard.stats.interviews, 2);
      expect(dashboard.recentActivity, hasLength(2));
    });
  });

  group('JobSearchResponseDto', () {
    test('unwraps saved job records and keeps saved state', () {
      final response = JobSearchResponseDto.fromJson({
        'jobs': [
          {
            'saved': true,
            'job': {
              '_id': 'job-1',
              'title': 'Flutter Developer',
              'company': 'TARMOQDA',
            },
          },
        ],
      }).toDomain();

      expect(response.total, 1);
      expect(response.jobs.single.id, 'job-1');
      expect(response.jobs.single.title, 'Flutter Developer');
      expect(response.jobs.single.company.name, 'TARMOQDA');
      expect(response.jobs.single.isSaved, isTrue);
    });
  });
}
