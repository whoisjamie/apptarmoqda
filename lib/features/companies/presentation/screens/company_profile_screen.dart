import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../reports/domain/entities/report_target_type.dart';
import '../../../reports/presentation/widgets/report_bottom_sheet.dart';
import '../controllers/company_profile_controller.dart';
import '../widgets/company_header.dart';
import '../widgets/company_info_section.dart';
import '../widgets/company_jobs_section.dart';
import '../widgets/company_safety_card.dart';
import '../widgets/company_verification_card.dart';

class CompanyProfileScreen extends ConsumerWidget {
  const CompanyProfileScreen({required this.companyId, super.key});

  final String companyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companyProfileControllerProvider(companyId));
    final controller = ref.read(
      companyProfileControllerProvider(companyId).notifier,
    );
    final company = state.company;

    return TarmoqdaScaffold(
      title: 'Kompaniya',
      actions: [
        IconButton(
          tooltip: context.tr('Shikoyat qilish'),
          onPressed: company == null
              ? null
              : () => _showReportSheet(context, company.id),
          icon: const Icon(Icons.flag_outlined),
        ),
      ],
      body: state.isLoading
          ? const AppLoadingView(message: 'Kompaniya yuklanmoqda...')
          : state.errorMessage != null
          ? AppErrorView(message: state.errorMessage!, onRetry: controller.load)
          : company == null
          ? const AppEmptyState(
              title: 'Kompaniya topilmadi',
              message: 'Bu kompaniya profili mavjud emas.',
              icon: Icons.business_outlined,
            )
          : ListView(
              children: [
                CompanyHeader(company: company),
                const SizedBox(height: AppSpacing.lg),
                CompanyVerificationCard(company: company),
                const SizedBox(height: AppSpacing.lg),
                const CompanySafetyCard(),
                const SizedBox(height: AppSpacing.lg),
                CompanyInfoSection(company: company),
                const SizedBox(height: AppSpacing.sectionGap),
                CompanyJobsSection(jobs: state.jobs),
              ],
            ),
    );
  }

  Future<void> _showReportSheet(BuildContext context, String targetId) async {
    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: ReportBottomSheet(
          targetId: targetId,
          targetType: ReportTargetType.business,
        ),
      ),
    );
    if (!context.mounted || submitted != true) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr('Hisobot yuborildi. TARMOQDA jamoasi ko‘rib chiqadi.'),
        ),
      ),
    );
  }
}
