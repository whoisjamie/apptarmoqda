import 'company_summary.dart';

final class Job {
  const Job({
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
  final CompanySummary company;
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

  Job copyWith({bool? isSaved}) {
    return Job(
      id: id,
      title: title,
      description: description,
      company: company,
      salaryLabel: salaryLabel,
      locationLabel: locationLabel,
      workLocationLabel: workLocationLabel,
      typeLabel: typeLabel,
      experienceLabel: experienceLabel,
      requirements: requirements,
      responsibilities: responsibilities,
      screeningQuestions: screeningQuestions,
      createdAt: createdAt,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
