import '../../domain/entities/resume_basics.dart';

final class ResumeBasicsDto {
  const ResumeBasicsDto({
    required this.firstname,
    required this.lastname,
    required this.headline,
    required this.field,
    required this.region,
    this.birthday,
    required this.address,
    required this.bio,
    required this.objective,
  });

  final String firstname;
  final String lastname;
  final String headline;
  final String field;
  final String region;
  final int? birthday;
  final String address;
  final String bio;
  final String objective;

  factory ResumeBasicsDto.fromJson(Object? json) {
    final map = _map(json);
    return ResumeBasicsDto(
      firstname: _string(map['firstname'] ?? map['first'] ?? map['firstName']),
      lastname: _string(map['lastname'] ?? map['last'] ?? map['lastName']),
      headline: _string(map['headline'] ?? map['title']),
      field: _string(map['field']),
      region: _string(map['region']),
      birthday: _int(map['birthday'] ?? map['birthYear']),
      address: _string(map['address']),
      bio: _string(map['bio']),
      objective: _string(map['objective']),
    );
  }

  factory ResumeBasicsDto.fromEntity(ResumeBasics basics) {
    return ResumeBasicsDto(
      firstname: basics.firstname,
      lastname: basics.lastname,
      headline: basics.headline,
      field: basics.field,
      region: basics.region,
      birthday: basics.birthday,
      address: basics.address,
      bio: basics.bio,
      objective: basics.objective,
    );
  }

  ResumeBasics toDomain() {
    return ResumeBasics(
      firstname: firstname,
      lastname: lastname,
      headline: headline,
      field: field,
      region: region,
      birthday: birthday,
      address: address,
      bio: bio,
      objective: objective,
    );
  }

  Map<String, dynamic> toJson(String resumeId) {
    return {
      'rid': resumeId,
      'firstname': firstname,
      'lastname': lastname,
      'headline': headline,
      'field': field,
      'region': region,
      if (birthday != null) 'birthday': birthday,
      'address': address,
      'bio': bio,
      'objective': objective,
    };
  }

  static Map<String, dynamic> _map(Object? value) {
    return value is Map<String, dynamic> ? value : const {};
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';

  static int? _int(Object? value) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '');
  }
}
