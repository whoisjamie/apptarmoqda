import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../messaging/presentation/controllers/inbox_controller.dart';
import '../../../notifications/presentation/controllers/notifications_controller.dart';
import '../../../resume/presentation/controllers/resume_controller.dart';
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
        showAppBar: false,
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

      final resumeState = ref.read(resumeControllerProvider);
      if (resumeState.resume == null && !resumeState.isLoading) {
        ref.read(resumeControllerProvider.notifier).load();
      }

      final notificationsState = ref.read(notificationsControllerProvider);
      if (notificationsState.notifications.isEmpty &&
          !notificationsState.isLoading) {
        ref.read(notificationsControllerProvider.notifier).load();
      }

      final inboxState = ref.read(inboxControllerProvider);
      if (inboxState.conversations.isEmpty && !inboxState.isLoading) {
        ref.read(inboxControllerProvider.notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeControllerProvider);
    final dashboard = state.dashboard;
    final resume = ref.watch(
      resumeControllerProvider.select((resumeState) => resumeState.resume),
    );
    final firstName = resume?.basics.firstname.trim() ?? '';
    final unreadNotifications = ref.watch(
      notificationsControllerProvider.select(
        (notificationsState) => notificationsState.unreadCount,
      ),
    );

    return TarmoqdaScaffold(
      showAppBar: false,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Builder(
          key: ValueKey(
            state.isLoading && dashboard == null
                ? 'loading'
                : state.errorMessage != null && dashboard == null
                ? 'error'
                : 'content',
          ),
          builder: (context) {
            if (state.isLoading && dashboard == null) {
              return const _HomeSkeleton();
            }

            if (state.errorMessage != null && dashboard == null) {
              return Column(
                children: [
                  _HomeTopBar(unreadNotifications: unreadNotifications),
                  Expanded(
                    child: AppErrorView(
                      message: state.errorMessage!,
                      onRetry: ref.read(homeControllerProvider.notifier).load,
                    ),
                  ),
                ],
              );
            }

            return RefreshIndicator(
              onRefresh: ref.read(homeControllerProvider.notifier).load,
              child: ListView(
                children: [
                  _HomeTopBar(unreadNotifications: unreadNotifications),
                  const SizedBox(height: AppSpacing.xl),
                  _GreetingBlock(firstName: firstName),
                  const SizedBox(height: AppSpacing.lg),
                  _SearchEntry(onTap: () => context.go(RoutePaths.search)),
                  const SizedBox(height: AppSpacing.sectionGap),
                  if (resume != null && resume.completion < 1) ...[
                    _ProfileCompletionNudge(
                      completion: resume.completion,
                      onTap: () => context.go(RoutePaths.profile),
                    ),
                    const SizedBox(height: AppSpacing.sectionGap),
                  ],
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
      showAppBar: false,
      body: ListView(
        children: [
          const _HomeTopBar(),
          const SizedBox(height: AppSpacing.xl),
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

/// Brand row shown instead of an app bar: logo + wordmark on the left,
/// notification bell on the right for signed-in users.
class _HomeTopBar extends StatelessWidget {
  const _HomeTopBar({this.unreadNotifications});

  final int? unreadNotifications;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final unread = unreadNotifications;

    return Row(
      children: [
        const BrandLogo(size: 30),
        const SizedBox(width: AppSpacing.sm),
        Text(
          'TARMOQDA',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
            color: colorScheme.primary,
          ),
        ),
        const Spacer(),
        if (unread != null)
          IconButton.filledTonal(
            tooltip: context.tr('Bildirishnomalar'),
            onPressed: () => context.push(RoutePaths.notifications),
            icon: Badge(
              isLabelVisible: unread > 0,
              label: Text(unread > 9 ? '9+' : '$unread'),
              child: const Icon(Icons.notifications_none_rounded),
            ),
          ),
      ],
    );
  }
}

class _GreetingBlock extends StatelessWidget {
  const _GreetingBlock({required this.firstName});

  final String firstName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final greeting = firstName.isEmpty ? 'Salom' : 'Salom, $firstName';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${context.tr(greeting)} 👋',
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          context.tr('Bugun sizga mos ishlarni ko‘rib chiqing.'),
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _ProfileCompletionNudge extends StatelessWidget {
  const _ProfileCompletionNudge({
    required this.completion,
    required this.onTap,
  });

  final double completion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileCompletionBar(value: completion),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Text(
                  context.tr(
                    'To‘liq profil ish beruvchilar e’tiborini ko‘proq tortadi.',
                  ),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.chevron_right_rounded,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      button: true,
      label: context.tr('Ish qidirish'),
      child: Material(
        color: colorScheme.surfaceContainerHigh,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: SizedBox(
            height: AppSpacing.controlHeight + 8,
            child: Row(
              children: [
                const SizedBox(width: AppSpacing.md),
                Icon(Icons.search_rounded, color: colorScheme.onSurfaceVariant),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    context.tr('Ish qidirish'),
                    style: theme.textTheme.bodyMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeSkeleton extends StatelessWidget {
  const _HomeSkeleton();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppSkeleton.circle(size: 30),
              const SizedBox(width: AppSpacing.sm),
              const AppSkeleton(width: 120, height: 16),
              const Spacer(),
              AppSkeleton(
                width: 40,
                height: 40,
                borderRadius: AppRadius.circular(AppRadius.pill),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const AppSkeleton(width: 180, height: 26),
          const SizedBox(height: AppSpacing.sm),
          const AppSkeleton(width: 240, height: 14),
          const SizedBox(height: AppSpacing.lg),
          AppSkeleton(
            height: AppSpacing.controlHeight + 8,
            borderRadius: AppRadius.circular(AppRadius.pill),
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          Row(
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0) const SizedBox(width: AppSpacing.sm),
                const Expanded(
                  child: AppCard(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppSkeleton.circle(size: 36),
                        SizedBox(height: AppSpacing.sm),
                        AppSkeleton(width: 40, height: 22),
                        SizedBox(height: AppSpacing.xs),
                        AppSkeleton(width: 64, height: 12),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          const JobListSkeleton(itemCount: 2),
        ],
      ),
    );
  }
}
