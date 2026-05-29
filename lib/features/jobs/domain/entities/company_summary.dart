final class CompanySummary {
  const CompanySummary({
    required this.id,
    required this.name,
    this.logoUrl,
    this.isVerified = false,
  });

  final String id;
  final String name;
  final String? logoUrl;
  final bool isVerified;
}
