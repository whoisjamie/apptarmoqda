import '../../domain/entities/company.dart';
import '../../domain/entities/company_verification.dart';

final class CompanyDto {
  const CompanyDto({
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

  factory CompanyDto.fromJson(Object? json) {
    final map = _unwrap(json);
    return CompanyDto(
      id: _string(map['_id'] ?? map['id']),
      name: _string(
        map['name'] ??
            map['title'] ??
            map['businessName'] ??
            map['companyName'],
        fallback: 'Noma’lum kompaniya',
      ),
      logoUrl: _nullableString(
        map['logo'] ?? map['logoUrl'] ?? map['avatar'] ?? map['image'],
      ),
      verificationStatus: _verificationStatus(map),
      industry: _string(
        map['industry'] ?? map['field'] ?? map['category'],
        fallback: 'Soha ko‘rsatilmagan',
      ),
      location: _string(
        map['location'] ?? map['region'] ?? map['address'],
        fallback: 'Joylashuv ko‘rsatilmagan',
      ),
      size: _string(
        map['size'] ?? map['employees'] ?? map['companySize'],
        fallback: 'Hajm ko‘rsatilmagan',
      ),
      description: _string(map['description'] ?? map['about'] ?? map['bio']),
      website: _string(map['website'] ?? map['web'] ?? map['site']),
      contact: _string(map['contact'] ?? map['phone'] ?? map['email']),
      openJobsCount: _int(map['openJobs'] ?? map['jobsCount'] ?? map['jobs']),
    );
  }

  Company toDomain() {
    return Company(
      id: id,
      name: name,
      logoUrl: logoUrl,
      verificationStatus: verificationStatus,
      industry: industry,
      location: location,
      size: size,
      description: description,
      website: website,
      contact: contact,
      openJobsCount: openJobsCount,
    );
  }

  static Map<String, dynamic> _unwrap(Object? json) {
    if (json is Map<String, dynamic>) {
      final company = json['company'];
      if (company is Map<String, dynamic>) return company;
      return json;
    }
    return const <String, dynamic>{};
  }

  static CompanyVerificationStatus _verificationStatus(
    Map<String, dynamic> map,
  ) {
    final verification = map['verification'];
    if (map['verified'] == true ||
        map['isVerified'] == true ||
        map['is_verified'] == true) {
      return CompanyVerificationStatus.verified;
    }
    if (verification is Map<String, dynamic>) {
      if (verification['verified'] == true ||
          verification['status'] == 'verified') {
        return CompanyVerificationStatus.verified;
      }
      if (verification['status'] == 'pending') {
        return CompanyVerificationStatus.pending;
      }
    }
    final status = _string(
      map['status'] ?? map['verificationStatus'],
    ).toLowerCase();
    if (status == 'verified' || status == 'active') {
      return CompanyVerificationStatus.verified;
    }
    if (status == 'pending' || status == 'unverified') {
      return CompanyVerificationStatus.pending;
    }
    return CompanyVerificationStatus.unknown;
  }

  static String _string(Object? value, {String fallback = ''}) {
    if (value is Map<String, dynamic>) {
      return _string(value['name'] ?? value['title'], fallback: fallback);
    }
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? fallback : text;
  }

  static String? _nullableString(Object? value) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? null : text;
  }

  static int _int(Object? value) {
    if (value is List) return value.length;
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
