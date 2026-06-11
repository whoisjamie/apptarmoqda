import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../controllers/applications_controller.dart';
import '../widgets/interview_card.dart';

class InterviewsScreen extends ConsumerWidget {
  const InterviewsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        title: 'Suhbatlar',
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }
    if (!authState.isAuthenticated) {
      return TarmoqdaScaffold(
        title: 'Suhbatlar',
        body: ListView(
          children: [
            const AppEmptyState(
              title: 'Suhbatlarni ko‘rish uchun tizimga kiring',
              message: 'Rejalashtirilgan suhbatlar akkauntingizda chiqadi.',
              icon: Icons.event_available_outlined,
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
    return const _AuthenticatedInterviewsView();
  }
}

class _AuthenticatedInterviewsView extends ConsumerStatefulWidget {
  const _AuthenticatedInterviewsView();

  @override
  ConsumerState<_AuthenticatedInterviewsView> createState() =>
      _AuthenticatedInterviewsViewState();
}

class _AuthenticatedInterviewsViewState
    extends ConsumerState<_AuthenticatedInterviewsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(applicationsControllerProvider.notifier).loadInterviews();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(applicationsControllerProvider);

    return TarmoqdaScaffold(
      title: 'Suhbatlar',
      body: state.isLoadingInterviews && state.interviews.isEmpty
          ? const SingleChildScrollView(
              physics: NeverScrollableScrollPhysics(),
              child: TileListSkeleton(),
            )
          : state.interviewsErrorMessage != null && state.interviews.isEmpty
          ? AppErrorView(
              message: state.interviewsErrorMessage!,
              onRetry: ref
                  .read(applicationsControllerProvider.notifier)
                  .loadInterviews,
            )
          : RefreshIndicator(
              onRefresh: ref
                  .read(applicationsControllerProvider.notifier)
                  .loadInterviews,
              child: ListView(
                children: [
                  const ScreenHeader(
                    title: 'Yaqinlashayotgan suhbatlar',
                    subtitle: 'Bu ro‘yxat hozircha faqat o‘qish uchun.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (state.interviews.isEmpty)
                    const AppEmptyState(
                      title: 'Suhbatlar yo‘q',
                      message: 'Rejalashtirilgan suhbatlar shu yerda chiqadi.',
                      icon: Icons.event_busy_outlined,
                    )
                  else
                    ...state.interviews.map(
                      (interview) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: InterviewCard(interview: interview),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}
