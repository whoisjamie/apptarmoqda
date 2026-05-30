import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/application_detail.dart';
import '../../domain/entities/application_stage.dart';
import '../controllers/application_detail_controller.dart';
import '../controllers/applications_controller.dart';
import '../widgets/application_timeline.dart';
import '../widgets/interview_card.dart';
import '../widgets/withdraw_application_sheet.dart';

class ApplicationDetailScreen extends ConsumerWidget {
  const ApplicationDetailScreen({required this.applicationId, super.key});

  final String applicationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(applicationDetailControllerProvider(applicationId));
    final controller = ref.read(
      applicationDetailControllerProvider(applicationId).notifier,
    );
    final detail = state.detail;

    return TarmoqdaScaffold(
      title: 'Ariza',
      bottomNavigationBar: detail == null || detail.application.stage.isTerminal
          ? null
          : Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: DangerButton(
                label: 'Arizani qaytarib olish',
                icon: Icons.undo_rounded,
                isLoading: state.isWithdrawing,
                onPressed: () => _withdraw(context, ref, controller),
              ),
            ),
      body: state.isLoading
          ? const AppLoadingView(message: 'Ariza yuklanmoqda...')
          : state.errorMessage != null && detail == null
          ? AppErrorView(message: state.errorMessage!, onRetry: controller.load)
          : detail == null
          ? const AppEmptyState(
              title: 'Ariza topilmadi',
              message: 'Bu ariza mavjud emas yoki o‘chirilgan.',
              icon: Icons.assignment_late_outlined,
            )
          : _ApplicationDetailBody(detail: detail),
    );
  }

  Future<void> _withdraw(
    BuildContext context,
    WidgetRef ref,
    ApplicationDetailController controller,
  ) async {
    final confirmed = await showWithdrawApplicationSheet(context);
    if (!confirmed || !context.mounted) return;

    final success = await controller.withdraw();
    if (!context.mounted) return;

    if (success) {
      await ref.read(applicationsControllerProvider.notifier).load();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('Ariza qaytarib olindi.'))),
      );
      context.go(RoutePaths.applications);
      return;
    }

    final state = ref.read(applicationDetailControllerProvider(applicationId));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.tr(state.errorMessage ?? 'Amal bajarilmadi.')),
      ),
    );
  }
}

class _ApplicationDetailBody extends StatelessWidget {
  const _ApplicationDetailBody({required this.detail});

  final ApplicationDetail detail;

  @override
  Widget build(BuildContext context) {
    final application = detail.application;

    return ListView(
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                application.jobTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(application.companyName),
              const SizedBox(height: AppSpacing.md),
              ApplicationStageBadge(stage: application.stage.value),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        ApplicationTimeline(currentStage: application.stage),
        if (detail.notes.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppInfoBanner(
            title: 'Izohlar',
            message: detail.notes,
            localizeMessage: false,
          ),
        ],
        if (detail.answers.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Javoblar'),
          const SizedBox(height: AppSpacing.md),
          ...detail.answers.map(
            (answer) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      answer.question,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(answer.answer),
                  ],
                ),
              ),
            ),
          ),
        ],
        if (detail.interviews.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Suhbatlar'),
          const SizedBox(height: AppSpacing.md),
          ...detail.interviews.map(
            (interview) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: InterviewCard(interview: interview),
            ),
          ),
        ],
      ],
    );
  }
}
