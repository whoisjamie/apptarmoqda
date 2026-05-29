import '../../domain/entities/report.dart';
import 'report_dto.dart';

final class ReportsResponseDto {
  const ReportsResponseDto({required this.reports});

  final List<ReportDto> reports;

  factory ReportsResponseDto.fromJson(Map<String, dynamic> json) {
    final items = json['reports'];
    return ReportsResponseDto(
      reports: items is List
          ? items.map(ReportDto.fromJson).toList()
          : const <ReportDto>[],
    );
  }

  List<Report> toDomainList() {
    return reports.map((report) => report.toDomain()).toList();
  }
}
