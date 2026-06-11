import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../controllers/applications_controller.dart';
import '../widgets/application_card.dart';
import '../widgets/application_stage_filter.dart';

class ApplicationsScreen extends ConsumerWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        title: 'Arizalar',
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }
    if (!authState.isAuthenticated) {
      return const _GuestApplicationsView();
    }
    return const _AuthenticatedApplicationsView();
  }
}

class _AuthenticatedApplicationsView extends ConsumerStatefulWidget {
  const _AuthenticatedApplicationsView();

  @override
  ConsumerState<_AuthenticatedApplicationsView> createState() =>
      _AuthenticatedApplicationsViewState();
}

class _AuthenticatedApplicationsViewState
    extends ConsumerState<_AuthenticatedApplicationsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(applicationsControllerProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(applicationsControllerProvider);

    return TarmoqdaScaffold(
      title: 'Arizalar',
      body: Builder(
        builder: (context) {
          if (state.isLoading && state.applications.isEmpty) {
            return const SingleChildScrollView(
              physics: NeverScrollableScrollPhysics(),
              child: TileListSkeleton(),
            );
          }
          if (state.errorMessage != null && state.applications.isEmpty) {
            return AppErrorView(
              message: state.errorMessage!,
              onRetry: ref.read(applicationsControllerProvider.notifier).load,
            );
          }
          return RefreshIndicator(
            onRefresh: ref.read(applicationsControllerProvider.notifier).load,
            child: ListView(
              children: [
                ScreenHeader(
                  title: 'Arizalar',
                  subtitle: '${state.total} ta ariza',
                ),
                const SizedBox(height: AppSpacing.md),
                ApplicationStageFilter(
                  selectedStage: state.selectedStage,
                  onChanged: (stage) => ref
                      .read(applicationsControllerProvider.notifier)
                      .load(stage: stage, clearStage: stage == null),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (state.applications.isEmpty)
                  const AppEmptyState(
                    title: 'Arizalar yo‘q',
                    message: 'Vakansiyaga ariza yuborsangiz shu yerda chiqadi.',
                    icon: Icons.assignment_outlined,
                  )
                else
                  ...state.applications.map(
                    (application) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: ApplicationCard(
                        application: application,
                        onTap: () => context.push(
                          RoutePaths.applicationDetail(application.id),
                        ),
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
}

class _GuestApplicationsView extends StatelessWidget {
  const _GuestApplicationsView();

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      title: 'Arizalar',
      body: ListView(
        children: [
          const AppEmptyState(
            title: 'Arizalarni ko‘rish uchun tizimga kiring',
            message: 'Yuborgan arizalaringiz akkauntingizda saqlanadi.',
            icon: Icons.assignment_outlined,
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
