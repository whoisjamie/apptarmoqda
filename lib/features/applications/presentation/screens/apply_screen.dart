import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/application_answer.dart';
import '../controllers/apply_controller.dart';
import '../widgets/apply_job_summary_card.dart';
import '../widgets/screening_question_card.dart';

class ApplyScreen extends ConsumerStatefulWidget {
  const ApplyScreen({required this.postId, super.key});

  final String postId;

  @override
  ConsumerState<ApplyScreen> createState() => _ApplyScreenState();
}

class _ApplyScreenState extends ConsumerState<ApplyScreen> {
  final Map<String, TextEditingController> _answerControllers = {};

  @override
  void dispose() {
    for (final controller in _answerControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(applyControllerProvider(widget.postId));
    final controller = ref.read(
      applyControllerProvider(widget.postId).notifier,
    );
    final job = state.job;

    return TarmoqdaScaffold(
      title: 'Ariza yuborish',
      body: state.isLoading
          ? const AppLoadingView(message: 'Vakansiya yuklanmoqda...')
          : state.errorMessage != null && job == null
          ? AppErrorView(
              message: state.errorMessage!,
              onRetry: controller.loadJob,
            )
          : job == null
          ? const AppEmptyState(
              title: 'Vakansiya topilmadi',
              message: 'Ariza yuborish uchun vakansiya ma’lumoti kerak.',
              icon: Icons.work_off_outlined,
            )
          : ListView(
              children: [
                ApplyJobSummaryCard(job: job),
                const SizedBox(height: AppSpacing.lg),
                const AppInfoBanner(
                  title: 'Profilingiz ishlatiladi',
                  message:
                      'Arizangiz profil va rezyume ma’lumotlaringiz bilan yuboriladi.',
                ),
                const SizedBox(height: AppSpacing.lg),
                if (job.screeningQuestions.isEmpty)
                  const AppInfoBanner(
                    title: 'Qo‘shimcha savollar yo‘q',
                    message: 'Bu vakansiyada qo‘shimcha savollar yo‘q.',
                  )
                else ...[
                  const SectionHeader(title: 'Screening savollari'),
                  const SizedBox(height: AppSpacing.md),
                  ...job.screeningQuestions.map(
                    (question) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: ScreeningQuestionCard(
                        question: question,
                        controller: _controllerFor(question),
                      ),
                    ),
                  ),
                ],
                if (state.errorMessage != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppWarningBanner(
                    title: 'Ariza yuborilmadi',
                    message: state.errorMessage!,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  label: 'Ariza yuborish',
                  icon: Icons.send_rounded,
                  isLoading: state.isSubmitting,
                  onPressed: _submit,
                ),
              ],
            ),
    );
  }

  TextEditingController _controllerFor(String question) {
    return _answerControllers.putIfAbsent(question, TextEditingController.new);
  }

  Future<void> _submit() async {
    final answers = _answerControllers.entries
        .map(
          (entry) => ApplicationAnswer(
            question: entry.key,
            answer: entry.value.text.trim(),
          ),
        )
        .toList();
    final success = await ref
        .read(applyControllerProvider(widget.postId).notifier)
        .submit(answers);
    if (!mounted || !success) return;

    final state = ref.read(applyControllerProvider(widget.postId));
    final application = state.submittedApplication;
    final job = state.job;
    context.go(
      RoutePaths.applicationSuccess(
        id: application?.id,
        title: job?.title,
        company: job?.company.name,
      ),
    );
  }
}
