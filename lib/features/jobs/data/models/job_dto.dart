import '../../domain/entities/job.dart';
import 'company_summary_dto.dart';

final class JobDto {
  const JobDto({
    required this.id,
    required this.title,
    required this.description,
    required this.company,
    required this.salaryLabel,
    required this.locationLabel,
    required this.workLocationLabel,
    required this.typeLabel,
    required this.experienceLabel,
    this.requirements = const [],
    this.responsibilities = const [],
    this.screeningQuestions = const [],
    this.createdAt,
    this.isSaved = false,
  });

  final String id;
  final String title;
  final String description;
  final CompanySummaryDto company;
  final String salaryLabel;
  final String locationLabel;
  final String workLocationLabel;
  final String typeLabel;
  final String experienceLabel;
  final List<String> requirements;
  final List<String> responsibilities;
  final List<String> screeningQuestions;
  final DateTime? createdAt;
  final bool isSaved;

  factory JobDto.fromJson(Map<String, dynamic> json) {
    final normalizedJson = _normalizeJobJson(json);

    return JobDto(
      id: _string(normalizedJson['_id'] ?? normalizedJson['id']),
      title: _string(normalizedJson['title'], fallback: 'Nomsiz vakansiya'),
      description: _string(
        normalizedJson['description'] ?? normalizedJson['desc'],
      ),
      company: CompanySummaryDto.fromJson(
        normalizedJson['company'] ??
            normalizedJson['business'] ??
            normalizedJson['biz'] ??
            normalizedJson['companyName'],
      ),
      salaryLabel: _salaryLabel(normalizedJson),
      locationLabel: _locationLabel(normalizedJson),
      workLocationLabel: _workLocationLabel(
        normalizedJson['location'] ?? normalizedJson['workLocation'],
      ),
      typeLabel: _jobTypeLabel(
        normalizedJson['type'] ?? normalizedJson['jobtype'],
      ),
      experienceLabel: _experienceLabel(
        normalizedJson['experienceLevel'] ?? normalizedJson['experience'],
      ),
      requirements: _stringList(
        normalizedJson['requirements'] ?? normalizedJson['reqs'],
      ),
      responsibilities: _stringList(
        normalizedJson['responsibilities'] ??
            normalizedJson['tasks'] ??
            normalizedJson['duties'],
      ),
      screeningQuestions: _questions(
        normalizedJson['questions'] ?? normalizedJson['screeningQuestions'],
      ),
      createdAt: DateTime.tryParse(_string(normalizedJson['createdAt'])),
      isSaved:
          normalizedJson['saved'] == true ||
          normalizedJson['isSaved'] == true ||
          normalizedJson['bookmarked'] == true,
    );
  }

  Job toDomain() {
    return Job(
      id: id,
      title: title,
      description: description,
      company: company.toDomain(),
      salaryLabel: salaryLabel,
      locationLabel: locationLabel,
      workLocationLabel: workLocationLabel,
      typeLabel: typeLabel,
      experienceLabel: experienceLabel,
      requirements: requirements,
      responsibilities: responsibilities,
      screeningQuestions: screeningQuestions,
      createdAt: createdAt,
      isSaved: isSaved,
    );
  }

  static String _salaryLabel(Map<String, dynamic> json) {
    final salary = json['salary'];
    if (salary is String && salary.trim().isNotEmpty) {
      return salary.trim();
    }
    if (salary is Map<String, dynamic>) {
      final min = _number(salary['min'] ?? salary['salaryMin']);
      final max = _number(salary['max'] ?? salary['salaryMax']);
      return _rangeLabel(min, max);
    }

    final min = _number(json['salaryMin'] ?? json['min']);
    final max = _number(json['salaryMax'] ?? json['max']);
    return _rangeLabel(min, max);
  }

  static Map<String, dynamic> _normalizeJobJson(Map<String, dynamic> json) {
    final nested = json['job'] ?? json['post'] ?? json['vacancy'];
    if (nested is Map<String, dynamic>) {
      return {
        ...json,
        ...nested,
        if (json['saved'] == true ||
            json['isSaved'] == true ||
            json['bookmarked'] == true)
          'saved': true,
      };
    }
    return json;
  }

  static String _rangeLabel(num? min, num? max) {
    if (min == null && max == null) {
      return 'Maosh ko‘rsatilmagan';
    }
    if (min != null && max != null) {
      return '${_money(min)}–${_money(max)} so‘m';
    }
    if (min != null) {
      return '${_money(min)} so‘mdan';
    }
    return '${_money(max!)} so‘mgacha';
  }

  static String _money(num value) {
    final text = value.round().toString();
    final buffer = StringBuffer();
    for (var index = 0; index < text.length; index++) {
      final fromEnd = text.length - index;
      buffer.write(text[index]);
      if (fromEnd > 1 && fromEnd % 3 == 1) {
        buffer.write(' ');
      }
    }
    return buffer.toString();
  }

  static String _locationLabel(Map<String, dynamic> json) {
    final region = json['region'];
    if (region is Map<String, dynamic>) {
      final regionName = _string(region['name'] ?? region['title']);
      if (regionName.isNotEmpty) {
        return regionName;
      }
    }

    final locationText = _string(
      json['regionName'] ?? json['address'] ?? json['city'],
    );
    if (locationText.isNotEmpty) {
      return locationText;
    }

    return 'Joylashuv ko‘rsatilmagan';
  }

  static String _workLocationLabel(Object? value) {
    return switch (_string(value)) {
      'onsite' => 'Ofisda',
      'remote' => 'Masofadan',
      'hybrid' => 'Hybrid',
      final text when text.isNotEmpty => text,
      _ => 'Format ko‘rsatilmagan',
    };
  }

  static String _jobTypeLabel(Object? value) {
    return switch (_string(value)) {
      'fulltime' => 'To‘liq stavka',
      'parttime' => 'Yarim stavka',
      'contract' => 'Shartnoma',
      'freelance' => 'Freelance',
      'internship' => 'Amaliyot',
      final text when text.isNotEmpty => text,
      _ => 'Tur ko‘rsatilmagan',
    };
  }

  static String _experienceLabel(Object? value) {
    return switch (_string(value)) {
      'junior' => 'Junior',
      'mid' => 'Middle',
      'senior' => 'Senior',
      'lead' => 'Lead',
      final text when text.isNotEmpty => text,
      _ => 'Tajriba ko‘rsatilmagan',
    };
  }

  static List<String> _stringList(Object? value) {
    if (value is List) {
      return value
          .map((item) => item.toString().trim())
          .where((item) => item.isNotEmpty)
          .toList();
    }
    return const [];
  }

  static List<String> _questions(Object? value) {
    if (value is List) {
      return value
          .map((item) {
            if (item is Map<String, dynamic>) {
              return _string(item['question'] ?? item['title'] ?? item['text']);
            }
            return item.toString().trim();
          })
          .where((item) => item.isNotEmpty)
          .toList();
    }
    return const [];
  }

  static String _string(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim();
    if (text == null || text.isEmpty) {
      return fallback;
    }
    return text;
  }

  static num? _number(Object? value) {
    if (value is num) {
      return value;
    }
    return num.tryParse(value?.toString() ?? '');
  }
}
