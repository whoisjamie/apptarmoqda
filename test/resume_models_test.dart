import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/features/resume/data/models/resume_dto.dart';
import 'package:tarmoqda_candidate/features/resume/data/models/resume_job_preferences_dto.dart';
import 'package:tarmoqda_candidate/features/resume/domain/entities/resume_job_preferences.dart';

void main() {
  group('ResumeDto', () {
    test('parses missing resume fields defensively', () {
      final resume = ResumeDto.fromJson(
        resumeJson: const {},
        profileJson: const {},
      ).toDomain();

      expect(resume.id, '');
      expect(resume.basics.fullName, 'Nom ko‘rsatilmagan');
      expect(resume.contact.phone, '');
      expect(resume.experience, isEmpty);
      expect(resume.education, isEmpty);
      expect(resume.skills.skills, isEmpty);
      expect(resume.jobPreferences.hasAny, isFalse);
    });

    test('calculates profile completion from MVP sections', () {
      final resume = ResumeDto.fromJson(
        profileJson: {'email': 'candidate@tarmoqda.uz'},
        resumeJson: {
          'resume': {
            '_id': 'resume-1',
            'resumeUrl': 'https://files.tarmoqda.uz/resume.pdf',
            'basics': {
              'firstname': 'Aziz',
              'lastname': 'Karimov',
              'headline': 'Flutter Developer',
            },
            'contact': {'phone': '+998901234567'},
            'experience': [
              {'title': 'Developer', 'company': 'Acme'},
            ],
            'education': [
              {'school': 'TUIT'},
            ],
            'skills': ['Flutter', 'Dart', 'Riverpod'],
            'langs': ['Uzbek'],
            'jobPref': {'jobtype': 'fulltime'},
          },
        },
      ).toDomain();

      expect(resume.completion, 1);
    });
  });

  group('ResumeJobPreferencesDto', () {
    test('serializes supported API fields only', () {
      final dto = ResumeJobPreferencesDto.fromEntity(
        const ResumeJobPreferences(
          jobtype: 'fulltime',
          field: 'Technology',
          location: 'remote',
          min: 3000000,
          max: 8000000,
          remote: true,
        ),
      );

      expect(dto.toJson(), {
        'jobtype': 'fulltime',
        'field': 'Technology',
        'location': 'remote',
        'min': 3000000,
        'max': 8000000,
        'remote': true,
      });
    });
  });
}
