import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../../jobs/domain/entities/job.dart';
import '../controllers/saved_jobs_controller.dart';
import '../widgets/saved_job_card.dart';

class SavedJobsScreen extends ConsumerWidget {
  const SavedJobsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        showAppBar: false,
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }

    if (!authState.isAuthenticated) {
      return const _GuestSavedJobsView();
    }

    return const _AuthenticatedSavedJobsView();
  }
}

class _AuthenticatedSavedJobsView extends ConsumerStatefulWidget {
  const _AuthenticatedSavedJobsView();

  @override
  ConsumerState<_AuthenticatedSavedJobsView> createState() =>
      _AuthenticatedSavedJobsViewState();
}

class _AuthenticatedSavedJobsViewState
    extends ConsumerState<_AuthenticatedSavedJobsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(savedJobsControllerProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(savedJobsControllerProvider);

    return TarmoqdaScaffold(
      showAppBar: false,
      body: Builder(
        builder: (context) {
          if (state.isLoading && state.jobs.isEmpty) {
            return const SingleChildScrollView(
              physics: NeverScrollableScrollPhysics(),
              child: JobListSkeleton(),
            );
          }

          if (state.errorMessage != null && state.jobs.isEmpty) {
            return AppErrorView(
              message: state.errorMessage!,
              onRetry: ref.read(savedJobsControllerProvider.notifier).load,
            );
          }

          if (state.jobs.isEmpty) {
            return AppEmptyState(
              title: 'Hali vakansiya saqlanmagan',
              message:
                  'Yoqqan vakansiyani saqlang, keyin u shu yerda ko‘rinadi.',
              icon: Icons.bookmark_border_rounded,
              actionLabel: 'Ish qidirish',
              onAction: () => context.go(RoutePaths.search),
            );
          }

          return RefreshIndicator(
            onRefresh: ref.read(savedJobsControllerProvider.notifier).load,
            child: ListView(
              children: [
                ScreenHeader(
                  title: 'Saqlangan vakansiyalar',
                  subtitle: '${state.total} ta vakansiya',
                ),
                const SizedBox(height: AppSpacing.lg),
                ...state.jobs.map(
                  (job) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: SavedJobCard(
                      job: job,
                      isRemoving: state.removingJobId == job.id,
                      onTap: () => _openJobDetail(job),
                      onRemove: () => _removeJob(job),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _openJobDetail(Job job) {
    context.push(RoutePaths.jobDetail(job.id));
  }

  Future<void> _removeJob(Job job) async {
    final success = await ref
        .read(savedJobsControllerProvider.notifier)
        .remove(job.id);
    if (!mounted) {
      return;
    }

    final state = ref.read(savedJobsControllerProvider);
    final message = success
        ? 'Vakansiya saqlanganlardan olib tashlandi.'
        : state.actionErrorMessage ?? 'Vakansiyani olib tashlab bo‘lmadi.';

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.tr(message))));
  }
}

class _GuestSavedJobsView extends StatelessWidget {
  const _GuestSavedJobsView();

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      showAppBar: false,
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Saqlangan vakansiyalar',
            subtitle: 'Yoqqan ishlaringizni shu yerda saqlab boring.',
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          const AppEmptyState(
            title: 'Saqlangan vakansiyalarni ko‘rish uchun tizimga kiring',
            message:
                'Akkauntga kirganingizdan keyin yoqqan ishlarni shu yerda saqlab borasiz.',
            icon: Icons.bookmark_border_rounded,
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Kirish',
            icon: Icons.login_rounded,
            onPressed: () => context.go(RoutePaths.signIn),
          ),
          const SizedBox(height: AppSpacing.sm),
          SecondaryButton(
            label: 'Ish qidirish',
            icon: Icons.search_rounded,
            onPressed: () => context.go(RoutePaths.search),
          ),
        ],
      ),
    );
  }
}
