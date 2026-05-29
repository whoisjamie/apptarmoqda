import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../controllers/job_action_result.dart';
import '../controllers/job_detail_controller.dart';
import '../widgets/job_detail_header.dart';
import '../widgets/job_detail_section.dart';
import '../widgets/login_required_sheet.dart';

class JobDetailScreen extends ConsumerWidget {
  const JobDetailScreen({required this.jobId, super.key});

  final String jobId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(jobDetailControllerProvider(jobId));
    final controller = ref.read(jobDetailControllerProvider(jobId).notifier);
    final job = state.job;

    return TarmoqdaScaffold(
      title: 'Vakansiya',
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: PrimaryButton(
          label: 'Ariza yuborish',
          icon: Icons.send_rounded,
          onPressed: job == null ? null : () => _handleApplyTap(context, ref),
        ),
      ),
      body: state.isLoading
          ? const AppLoadingView(message: 'Vakansiya yuklanmoqda...')
          : state.errorMessage != null
          ? AppErrorView(message: state.errorMessage!, onRetry: controller.load)
          : job == null
          ? const AppEmptyState(
              title: 'Vakansiya topilmadi',
              message: 'Bu vakansiya o‘chirilgan yoki mavjud emas.',
              icon: Icons.work_off_outlined,
            )
          : ListView(
              children: [
                JobDetailHeader(
                  job: job,
                  isSaving: state.isSaving,
                  onSaveTap: () async {
                    final result = await controller.toggleSave();
                    if (!context.mounted) {
                      return;
                    }
                    _handleSaveResult(context, result, job.isSaved);
                  },
                  onShareTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ulashish keyingi bosqichda qo‘shiladi.'),
                      ),
                    );
                  },
                  onReportTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Shikoyat yuborish keyingi bosqichda qo‘shiladi.',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                const AppWarningBanner(
                  title: 'Xavfsizlik eslatmasi',
                  message: 'Hech qachon ishga kirish uchun pul to‘lamang.',
                ),
                const SizedBox(height: AppSpacing.lg),
                JobDetailSection(
                  title: 'Ish haqida',
                  child: Text(
                    job.description.isEmpty
                        ? 'Tavsif ko‘rsatilmagan.'
                        : job.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                if (job.requirements.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  JobDetailSection(
                    title: 'Talablar',
                    child: _BulletList(items: job.requirements),
                  ),
                ],
                if (job.responsibilities.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  JobDetailSection(
                    title: 'Vazifalar',
                    child: _BulletList(items: job.responsibilities),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                JobDetailSection(
                  title: 'Kompaniya',
                  child: Row(
                    children: [
                      CircleAvatar(
                        child: Text(job.company.name.characters.first),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              job.company.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            if (job.company.isVerified) ...[
                              const SizedBox(height: AppSpacing.xs),
                              const VerifiedBadge(),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  void _handleSaveResult(
    BuildContext context,
    JobActionResult result,
    bool wasSaved,
  ) {
    switch (result) {
      case JobActionResult.success:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              wasSaved
                  ? 'Vakansiya saqlanganlardan olindi.'
                  : 'Vakansiya saqlandi.',
            ),
          ),
        );
      case JobActionResult.loginRequired:
        showLoginRequiredSheet(context, title: 'Saqlash uchun tizimga kiring');
      case JobActionResult.failure:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Amal bajarilmadi. Qayta urinib ko‘ring.'),
          ),
        );
    }
  }

  void _handleApplyTap(BuildContext context, WidgetRef ref) {
    final isAuthenticated = ref.read(authControllerProvider).isAuthenticated;
    if (!isAuthenticated) {
      showLoginRequiredSheet(
        context,
        title: 'Ariza yuborish uchun tizimga kiring',
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ariza yuborish keyingi bosqichda qo‘shiladi.'),
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• '),
              Expanded(
                child: Text(
                  item,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }
}
