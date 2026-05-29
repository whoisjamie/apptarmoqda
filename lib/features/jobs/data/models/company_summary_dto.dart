import '../../domain/entities/company_summary.dart';

final class CompanySummaryDto {
  const CompanySummaryDto({
    required this.id,
    required this.name,
    this.logoUrl,
    this.isVerified = false,
  });

  final String id;
  final String name;
  final String? logoUrl;
  final bool isVerified;

  factory CompanySummaryDto.fromJson(Object? json) {
    if (json is String) {
      return CompanySummaryDto(id: '', name: json);
    }
    if (json is! Map<String, dynamic>) {
      return const CompanySummaryDto(id: '', name: 'Noma’lum kompaniya');
    }

    return CompanySummaryDto(
      id: _string(json['_id'] ?? json['id']),
      name: _string(
        json['name'] ??
            json['title'] ??
            json['companyName'] ??
            json['businessName'],
        fallback: 'Noma’lum kompaniya',
      ),
      logoUrl: _nullableString(
        json['logo'] ?? json['logoUrl'] ?? json['avatar'],
      ),
      isVerified:
          json['verified'] == true ||
          json['isVerified'] == true ||
          json['is_verified'] == true,
    );
  }

  CompanySummary toDomain() {
    return CompanySummary(
      id: id,
      name: name,
      logoUrl: logoUrl,
      isVerified: isVerified,
    );
  }

  static String _string(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim();
    if (text == null || text.isEmpty) {
      return fallback;
    }
    return text;
  }

  static String? _nullableString(Object? value) {
    final text = value?.toString().trim();
    if (text == null || text.isEmpty) {
      return null;
    }
    return text;
  }
}
