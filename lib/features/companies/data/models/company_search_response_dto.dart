import '../../domain/entities/company.dart';
import 'company_dto.dart';

final class CompanySearchResponseDto {
  const CompanySearchResponseDto({
    required this.companies,
    required this.total,
  });

  final List<CompanyDto> companies;
  final int total;

  factory CompanySearchResponseDto.fromJson(Map<String, dynamic> json) {
    final items = json['companies'];
    final companies = items is List
        ? items.map(CompanyDto.fromJson).toList()
        : const <CompanyDto>[];
    return CompanySearchResponseDto(
      companies: companies,
      total: _int(json['total'], fallback: companies.length),
    );
  }

  List<Company> toDomainList() {
    return companies.map((company) => company.toDomain()).toList();
  }

  static int _int(Object? value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
