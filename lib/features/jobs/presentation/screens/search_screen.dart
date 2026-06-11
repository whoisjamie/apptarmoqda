import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/job.dart';
import '../../domain/entities/job_search_query.dart';
import '../controllers/job_action_result.dart';
import '../controllers/job_search_controller.dart';
import '../widgets/job_filter_sheet.dart';
import '../widgets/job_search_header.dart';
import '../widgets/login_required_sheet.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = ref.read(jobSearchControllerProvider);
      if (!state.isLoading &&
          state.jobs.isEmpty &&
          state.errorMessage == null) {
        ref.read(jobSearchControllerProvider.notifier).loadInitial();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(jobSearchControllerProvider);
    final controller = ref.read(jobSearchControllerProvider.notifier);

    return TarmoqdaScaffold(
      title: 'Ish qidirish',
      showBackButton: false,
      body: RefreshIndicator(
        onRefresh: controller.retry,
        child: ListView(
          children: [
            JobSearchHeader(
              onSubmitted: controller.searchKeyword,
              onFilterTap: () => _showFilterSheet(context, state.query),
            ),
            const SizedBox(height: AppSpacing.md),
            _ActiveFilterChips(query: state.query),
            const SizedBox(height: AppSpacing.sectionGap),
            if (state.isLoading)
              const JobListSkeleton()
            else if (state.errorMessage != null)
              AppErrorView(
                message: state.errorMessage!,
                onRetry: controller.retry,
              )
            else if (state.isEmpty)
              AppEmptyState(
                title: 'Vakansiya topilmadi',
                message: 'Qidiruv so‘zini yoki filtrlarni o‘zgartirib ko‘ring.',
                icon: Icons.search_off_rounded,
                actionLabel: state.query.hasFilters
                    ? 'Filtrlarni tozalash'
                    : null,
                onAction: state.query.hasFilters
                    ? controller.loadInitial
                    : null,
              )
            else ...[
              SectionHeader(title: '${state.total} ta vakansiya'),
              const SizedBox(height: AppSpacing.md),
              for (final job in state.jobs) ...[
                _JobListCard(job: job),
                const SizedBox(height: AppSpacing.md),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _showFilterSheet(
    BuildContext context,
    JobSearchQuery query,
  ) async {
    final result = await showModalBottomSheet<JobSearchQuery>(
      context: context,
      isScrollControlled: true,
      builder: (context) => JobFilterSheet(initialQuery: query),
    );
    if (result == null || !mounted) {
      return;
    }
    await ref.read(jobSearchControllerProvider.notifier).search(result);
  }
}

class _JobListCard extends ConsumerWidget {
  const _JobListCard({required this.job});

  final Job job;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return JobCard(
      title: job.title,
      companyName: job.company.name,
      logoUrl: job.company.logoUrl,
      heroTag: 'job-logo-${job.id}',
      salary: job.salaryLabel,
      location: job.locationLabel,
      workType: job.workLocationLabel,
      jobType: job.typeLabel,
      experience: job.experienceLabel,
      isVerified: job.company.isVerified,
      isSaved: job.isSaved,
      onTap: () => context.push(RoutePaths.jobDetail(job.id)),
      onSaveTap: () async {
        final result = await ref
            .read(jobSearchControllerProvider.notifier)
            .toggleSave(job);
        if (!context.mounted) {
          return;
        }
        _handleJobActionResult(context, result, job.isSaved);
      },
    );
  }

  void _handleJobActionResult(
    BuildContext context,
    JobActionResult result,
    bool wasSaved,
  ) {
    switch (result) {
      case JobActionResult.success:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                wasSaved
                    ? 'Vakansiya saqlanganlardan olindi.'
                    : 'Vakansiya saqlandi.',
              ),
            ),
          ),
        );
      case JobActionResult.loginRequired:
        showLoginRequiredSheet(context, title: 'Saqlash uchun tizimga kiring');
      case JobActionResult.failure:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr('Amal bajarilmadi. Qayta urinib ko‘ring.'),
            ),
          ),
        );
    }
  }
}

class _ActiveFilterChips extends StatelessWidget {
  const _ActiveFilterChips({required this.query});

  final JobSearchQuery query;

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[
      if (query.search != null && query.search!.isNotEmpty)
        WorkTypeChip(label: query.search!, icon: Icons.search_rounded),
      if (query.type != null) WorkTypeChip(label: _typeLabel(query.type!)),
      if (query.location != null)
        WorkTypeChip(
          label: _locationLabel(query.location!),
          icon: Icons.location_on_outlined,
        ),
      if (query.experienceLevel != null)
        WorkTypeChip(
          label: _experienceLabel(query.experienceLevel!),
          icon: Icons.timeline_rounded,
        ),
      if (query.region != null)
        WorkTypeChip(label: 'Region ${query.region}', icon: Icons.map_outlined),
      if (query.field != null)
        WorkTypeChip(
          label: 'Soha ${query.field}',
          icon: Icons.category_outlined,
        ),
      if (query.salaryMin != null || query.salaryMax != null)
        WorkTypeChip(label: 'Maosh filtri', icon: Icons.payments_outlined),
    ];

    if (chips.isEmpty) {
      return const AppInfoBanner(
        title: 'Mehmon rejimi',
        message: 'Vakansiyalarni tizimga kirmasdan ko‘rishingiz mumkin.',
      );
    }

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: chips,
    );
  }

  String _typeLabel(String value) {
    return switch (value) {
      'fulltime' => 'To‘liq stavka',
      'parttime' => 'Yarim stavka',
      'contract' => 'Shartnoma',
      'freelance' => 'Freelance',
      'internship' => 'Amaliyot',
      _ => value,
    };
  }

  String _locationLabel(String value) {
    return switch (value) {
      'onsite' => 'Ofisda',
      'remote' => 'Masofadan',
      'hybrid' => 'Hybrid',
      _ => value,
    };
  }

  String _experienceLabel(String value) {
    return switch (value) {
      'junior' => 'Junior',
      'mid' => 'Middle',
      'senior' => 'Senior',
      'lead' => 'Lead',
      _ => value,
    };
  }
}
