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
import '../controllers/home_controller.dart';
import '../widgets/application_summary_card.dart';
import '../widgets/dashboard_stat_card.dart';
import '../widgets/recommended_jobs_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        title: 'Bosh sahifa',
        showBackButton: false,
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }

    if (!authState.isAuthenticated) {
      return const _GuestHomeView();
    }

    return const _AuthenticatedHomeView();
  }
}

class _AuthenticatedHomeView extends ConsumerStatefulWidget {
  const _AuthenticatedHomeView();

  @override
  ConsumerState<_AuthenticatedHomeView> createState() =>
      _AuthenticatedHomeViewState();
}

class _AuthenticatedHomeViewState
    extends ConsumerState<_AuthenticatedHomeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(homeControllerProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeControllerProvider);
    final dashboard = state.dashboard;

    return TarmoqdaScaffold(
      title: 'Bosh sahifa',
      showBackButton: false,
      actions: [
        IconButton(
          tooltip: context.tr('Bildirishnomalar'),
          onPressed: () => context.push(RoutePaths.notifications),
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      ],
      body: Builder(
        builder: (context) {
          if (state.isLoading && dashboard == null) {
            return const AppLoadingView(message: 'Bosh sahifa yuklanmoqda...');
          }

          if (state.errorMessage != null && dashboard == null) {
            return AppErrorView(
              message: state.errorMessage!,
              onRetry: ref.read(homeControllerProvider.notifier).load,
            );
          }

          return RefreshIndicator(
            onRefresh: ref.read(homeControllerProvider.notifier).load,
            child: ListView(
              children: [
                const ScreenHeader(
                  title: 'Salom',
                  subtitle: 'Bugun sizga mos ishlarni ko‘rib chiqing.',
                ),
                const SizedBox(height: AppSpacing.lg),
                _SearchEntry(onTap: () => context.go(RoutePaths.search)),
                const SizedBox(height: AppSpacing.sectionGap),
                if (dashboard != null) ...[
                  Row(
                    children: [
                      DashboardStatCard(
                        label: 'Arizalar',
                        value: dashboard.stats.applications,
                        icon: Icons.assignment_outlined,
                        onTap: () => context.push(RoutePaths.applications),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      DashboardStatCard(
                        label: 'Saqlanganlar',
                        value: dashboard.stats.savedJobs,
                        icon: Icons.bookmark_outline_rounded,
                        onTap: () => context.go(RoutePaths.saved),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      DashboardStatCard(
                        label: 'Suhbatlar',
                        value: dashboard.stats.interviews,
                        icon: Icons.event_available_outlined,
                        onTap: () => context.push(RoutePaths.interviews),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  ApplicationSummaryCard(
                    recentActivity: dashboard.recentActivity,
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                ],
                RecommendedJobsSection(
                  jobs: state.recommendedJobs,
                  savingJobId: state.savingJobId,
                  onJobTap: _openJobDetail,
                  onSaveTap: _toggleSave,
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

  Future<void> _toggleSave(Job job) async {
    final wasSaved = job.isSaved;
    final success = await ref
        .read(homeControllerProvider.notifier)
        .toggleRecommendedSave(job);
    if (!mounted) {
      return;
    }

    final state = ref.read(homeControllerProvider);
    final message = success
        ? wasSaved
              ? 'Vakansiya saqlanganlardan olib tashlandi.'
              : 'Vakansiya saqlandi.'
        : state.actionErrorMessage ?? 'Amal bajarilmadi.';

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.tr(message))));
  }
}

class _GuestHomeView extends StatelessWidget {
  const _GuestHomeView();

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      title: 'Bosh sahifa',
      showBackButton: false,
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Ish qidirishni boshlang',
            subtitle:
                'Vakansiyalarni mehmon sifatida ko‘ring yoki tavsiyalar uchun tizimga kiring.',
          ),
          const SizedBox(height: AppSpacing.lg),
          _SearchEntry(onTap: () => context.go(RoutePaths.search)),
          const SizedBox(height: AppSpacing.sectionGap),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Shaxsiy tavsiyalar uchun',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Arizalar, saqlangan vakansiyalar va suhbatlarni ko‘rish uchun akkauntingizga kiring.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  label: 'Tizimga kirish',
                  icon: Icons.login_rounded,
                  onPressed: () => context.go(RoutePaths.signIn),
                ),
                const SizedBox(height: AppSpacing.sm),
                SecondaryButton(
                  label: 'Ro‘yxatdan o‘tish',
                  icon: Icons.person_add_alt_rounded,
                  onPressed: () => context.go(RoutePaths.authPhone),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          const AppInfoBanner(
            title: 'Mehmon rejimi',
            message:
                'Ish qidirish ochiq. Saqlash va ariza yuborish uchun tizimga kirish kerak bo‘ladi.',
          ),
        ],
      ),
    );
  }
}

class _SearchEntry extends StatelessWidget {
  const _SearchEntry({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: const AbsorbPointer(
        child: AppSearchField(hintText: 'Ish qidirish'),
      ),
    );
  }
}
