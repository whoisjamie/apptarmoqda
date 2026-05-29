import '../../domain/entities/application.dart';
import 'application_dto.dart';

final class ApplicationsResponseDto {
  const ApplicationsResponseDto({
    required this.applications,
    required this.total,
  });

  final List<ApplicationDto> applications;
  final int total;

  factory ApplicationsResponseDto.fromJson(Map<String, dynamic> json) {
    final items = json['applications'];
    final applications = items is List
        ? items.map(ApplicationDto.fromJson).toList()
        : const <ApplicationDto>[];
    return ApplicationsResponseDto(
      applications: applications,
      total: _int(json['total'], fallback: applications.length),
    );
  }

  List<CandidateApplication> toDomainList() {
    return applications.map((item) => item.toDomain()).toList();
  }

  static int _int(Object? value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
