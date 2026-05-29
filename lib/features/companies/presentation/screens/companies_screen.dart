import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/companies_controller.dart';

class CompaniesScreen extends ConsumerStatefulWidget {
  const CompaniesScreen({super.key});

  @override
  ConsumerState<CompaniesScreen> createState() => _CompaniesScreenState();
}

class _CompaniesScreenState extends ConsumerState<CompaniesScreen> {
  final _searchController = TextEditingController();
  bool _loaded = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(companiesControllerProvider);

    if (!_loaded) {
      _loaded = true;
      Future.microtask(
        () => ref.read(companiesControllerProvider.notifier).search(),
      );
    }

    return TarmoqdaScaffold(
      title: 'Kompaniyalar',
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(companiesControllerProvider.notifier).search(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            ScreenHeader(
              title: 'Kompaniyalar',
              subtitle: state.total > 0
                  ? '${state.total} ta kompaniya'
                  : 'Ochiq kompaniya profillarini qidiring',
            ),
            const SizedBox(height: AppSpacing.lg),
            AppSearchField(
              controller: _searchController,
              hintText: 'Kompaniya nomi',
              onSubmitted: (value) => ref
                  .read(companiesControllerProvider.notifier)
                  .search(query: value),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (state.isLoading)
              const AppLoadingView(message: 'Kompaniyalar yuklanmoqda...')
            else if (state.errorMessage != null)
              AppErrorView(
                message: state.errorMessage!,
                onRetry: () =>
                    ref.read(companiesControllerProvider.notifier).search(),
              )
            else if (state.companies.isEmpty)
              const AppEmptyState(
                title: 'Kompaniya topilmadi',
                message:
                    'Kompaniya profillari vakansiya ichidan ham ochilishi mumkin.',
                icon: Icons.business_outlined,
              )
            else
              ...state.companies.map(
                (company) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: AppCard(
                    onTap: () => context.push(RoutePaths.company(company.id)),
                    child: Row(
                      children: [
                        CircleAvatar(
                          child: Text(
                            company.name.isEmpty
                                ? 'T'
                                : company.name.substring(0, 1).toUpperCase(),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                company.name,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(company.industry),
                            ],
                          ),
                        ),
                        if (company.isVerified) const VerifiedBadge(),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
