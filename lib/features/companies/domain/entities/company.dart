import 'company_verification.dart';

final class Company {
  const Company({
    required this.id,
    required this.name,
    required this.verificationStatus,
    this.logoUrl,
    this.industry = '',
    this.location = '',
    this.size = '',
    this.description = '',
    this.website = '',
    this.contact = '',
    this.openJobsCount = 0,
  });

  final String id;
  final String name;
  final String? logoUrl;
  final CompanyVerificationStatus verificationStatus;
  final String industry;
  final String location;
  final String size;
  final String description;
  final String website;
  final String contact;
  final int openJobsCount;

  bool get isVerified =>
      verificationStatus == CompanyVerificationStatus.verified;
}
