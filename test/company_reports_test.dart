import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/features/companies/data/models/company_dto.dart';
import 'package:tarmoqda_candidate/features/companies/data/models/company_search_response_dto.dart';
import 'package:tarmoqda_candidate/features/companies/domain/entities/company_verification.dart';
import 'package:tarmoqda_candidate/features/reports/data/models/report_request_dto.dart';
import 'package:tarmoqda_candidate/features/reports/data/models/reports_response_dto.dart';
import 'package:tarmoqda_candidate/features/reports/domain/entities/report_category.dart';
import 'package:tarmoqda_candidate/features/reports/domain/entities/report_target_type.dart';

void main() {
  group('CompanyDto', () {
    test('parses missing fields with safe defaults', () {
      final dto = CompanyDto.fromJson(<String, dynamic>{});

      expect(dto.id, isEmpty);
      expect(dto.name, 'Noma’lum kompaniya');
      expect(dto.verificationStatus, CompanyVerificationStatus.unknown);
      expect(dto.industry, 'Soha ko‘rsatilmagan');
      expect(dto.location, 'Joylashuv ko‘rsatilmagan');
    });

    test('parses verification status defensively', () {
      expect(
        CompanyDto.fromJson({'isVerified': true}).verificationStatus,
        CompanyVerificationStatus.verified,
      );
      expect(
        CompanyDto.fromJson({
          'verification': {'status': 'pending'},
        }).verificationStatus,
        CompanyVerificationStatus.pending,
      );
      expect(
        CompanyDto.fromJson({'status': 'active'}).verificationStatus,
        CompanyVerificationStatus.verified,
      );
    });
  });

  group('CompanySearchResponseDto', () {
    test('parses companies and total fallback', () {
      final dto = CompanySearchResponseDto.fromJson({
        'companies': [
          {'_id': 'c1', 'name': 'Uzum Market'},
        ],
      });

      expect(dto.total, 1);
      expect(dto.toDomainList().single.name, 'Uzum Market');
    });
  });

  group('ReportRequestDto', () {
    test('serializes documented numeric target and category values', () {
      final json = const ReportRequestDto(
        targetId: 'post1',
        targetType: ReportTargetType.post,
        category: ReportCategory.scam,
        reason: 'Pul so‘radi',
      ).toJson();

      expect(json, {
        'targetId': 'post1',
        'targetType': 1,
        'category': 2,
        'reason': 'Pul so‘radi',
      });
    });
  });

  group('ReportsResponseDto', () {
    test('parses reports defensively', () {
      final dto = ReportsResponseDto.fromJson({
        'reports': [
          {
            'targetId': 'biz1',
            'targetType': 4,
            'category': 1,
            'status': 'pending',
          },
        ],
      });

      final report = dto.toDomainList().single;
      expect(report.targetType, ReportTargetType.business);
      expect(report.category, ReportCategory.spam);
      expect(report.status, 'pending');
    });
  });
}
