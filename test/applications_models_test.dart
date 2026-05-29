import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/features/applications/data/models/application_answer_dto.dart';
import 'package:tarmoqda_candidate/features/applications/data/models/applications_response_dto.dart';
import 'package:tarmoqda_candidate/features/applications/domain/entities/application_answer.dart';
import 'package:tarmoqda_candidate/features/applications/domain/entities/application_stage.dart';

void main() {
  group('ApplicationStage', () {
    test('parses documented stage values and falls back safely', () {
      expect(applicationStageFromString('applied'), ApplicationStage.applied);
      expect(
        applicationStageFromString('screening'),
        ApplicationStage.screening,
      );
      expect(
        applicationStageFromString('interview'),
        ApplicationStage.interview,
      );
      expect(applicationStageFromString('offer'), ApplicationStage.offer);
      expect(applicationStageFromString('hired'), ApplicationStage.hired);
      expect(applicationStageFromString('rejected'), ApplicationStage.rejected);
      expect(applicationStageFromString('unknown'), ApplicationStage.applied);
    });
  });

  group('ApplicationsResponseDto', () {
    test('parses missing fields with safe defaults', () {
      final response = ApplicationsResponseDto.fromJson({
        'applications': [
          {'_id': 'app-1'},
        ],
      });
      final application = response.toDomainList().single;

      expect(response.total, 1);
      expect(application.id, 'app-1');
      expect(application.jobTitle, 'Vakansiya');
      expect(application.companyName, 'Noma’lum kompaniya');
      expect(application.stage, ApplicationStage.applied);
    });

    test('parses nested job data defensively', () {
      final response = ApplicationsResponseDto.fromJson({
        'total': 1,
        'applications': [
          {
            '_id': 'app-2',
            'stage': 'interview',
            'post': {
              '_id': 'job-2',
              'title': 'Flutter Developer',
              'company': 'TARMOQDA',
              'location': 'remote',
            },
          },
        ],
      });
      final application = response.toDomainList().single;

      expect(application.jobId, 'job-2');
      expect(application.jobTitle, 'Flutter Developer');
      expect(application.companyName, 'TARMOQDA');
      expect(application.stage, ApplicationStage.interview);
    });
  });

  group('ApplicationAnswerDto', () {
    test('serializes only supported apply answer fields', () {
      final dto = ApplicationAnswerDto.fromEntity(
        const ApplicationAnswer(question: 'Experience?', answer: '3 years'),
      );

      expect(dto.toJson(), {'question': 'Experience?', 'answer': '3 years'});
    });
  });
}
