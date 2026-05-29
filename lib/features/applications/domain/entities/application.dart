import 'application_stage.dart';

final class CandidateApplication {
  const CandidateApplication({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.companyName,
    required this.stage,
    this.salaryLabel = '',
    this.locationLabel = '',
    this.appliedAt = '',
    this.updatedAt = '',
  });

  final String id;
  final String jobId;
  final String jobTitle;
  final String companyName;
  final ApplicationStage stage;
  final String salaryLabel;
  final String locationLabel;
  final String appliedAt;
  final String updatedAt;
}
