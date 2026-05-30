import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../controllers/my_reports_controller.dart';
import '../widgets/my_report_card.dart';

class MyReportsScreen extends ConsumerStatefulWidget {
  const MyReportsScreen({super.key});

  @override
  ConsumerState<MyReportsScreen> createState() => _MyReportsScreenState();
}

class _MyReportsScreenState extends ConsumerState<MyReportsScreen> {
  bool _loaded = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final state = ref.watch(myReportsControllerProvider);

    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        title: 'Hisobotlar',
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }

    if (!authState.isAuthenticated) {
      _loaded = false;
      return TarmoqdaScaffold(
        title: 'Hisobotlar',
        body: ListView(
          children: [
            const AppEmptyState(
              title: 'Tizimga kiring',
              message:
                  'Yuborgan hisobotlaringizni ko‘rish uchun tizimga kiring.',
              icon: Icons.lock_outline_rounded,
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: 'Kirish',
              onPressed: () => context.go(RoutePaths.signIn),
            ),
            const SizedBox(height: AppSpacing.sm),
            SecondaryButton(
              label: 'Ish qidirish',
              onPressed: () => context.go(RoutePaths.search),
            ),
          ],
        ),
      );
    }

    if (!_loaded) {
      _loaded = true;
      Future.microtask(
        () => ref.read(myReportsControllerProvider.notifier).load(),
      );
    }

    return TarmoqdaScaffold(
      title: 'Hisobotlar',
      body: RefreshIndicator(
        onRefresh: () => ref.read(myReportsControllerProvider.notifier).load(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            ScreenHeader(
              title: 'Mening hisobotlarim',
              subtitle: state.reports.isEmpty
                  ? 'Yuborilgan shikoyatlar shu yerda ko‘rinadi'
                  : '${state.reports.length} ta hisobot',
            ),
            const SizedBox(height: AppSpacing.lg),
            if (state.isLoading)
              const AppLoadingView(message: 'Hisobotlar yuklanmoqda...')
            else if (state.errorMessage != null)
              AppErrorView(
                message: state.errorMessage!,
                onRetry: () =>
                    ref.read(myReportsControllerProvider.notifier).load(),
              )
            else if (state.reports.isEmpty)
              const AppEmptyState(
                title: 'Hisobot yo‘q',
                message: 'Siz hali shikoyat yubormagansiz.',
                icon: Icons.flag_outlined,
              )
            else
              ...state.reports.map(
                (report) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: MyReportCard(report: report),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
