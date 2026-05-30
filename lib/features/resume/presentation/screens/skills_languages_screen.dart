import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_skills.dart';
import '../controllers/resume_controller.dart';
import '../widgets/skill_chip_editor.dart';

class SkillsLanguagesScreen extends ConsumerStatefulWidget {
  const SkillsLanguagesScreen({super.key});

  @override
  ConsumerState<SkillsLanguagesScreen> createState() =>
      _SkillsLanguagesScreenState();
}

class _SkillsLanguagesScreenState extends ConsumerState<SkillsLanguagesScreen> {
  List<String> _skills = const [];
  List<String> _langs = const [];
  List<String> _interests = const [];
  bool _filled = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(resumeControllerProvider);
    final skills = state.resume?.skills;
    if (skills != null && !_filled) {
      _filled = true;
      _skills = skills.skills;
      _langs = skills.langs;
      _interests = skills.interests;
    }

    return TarmoqdaScaffold(
      title: 'Ko‘nikmalar',
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Ko‘nikmalar va tillar',
            subtitle: 'Ko‘nikma, til va qiziqishlarni chip sifatida kiriting.',
          ),
          const SizedBox(height: AppSpacing.lg),
          SkillChipEditor(
            label: 'Ko‘nikmalar',
            items: _skills,
            hintText: 'Masalan: Flutter',
            onChanged: (items) => setState(() => _skills = items),
          ),
          const SizedBox(height: AppSpacing.md),
          SkillChipEditor(
            label: 'Tillar',
            items: _langs,
            hintText: 'Masalan: English',
            onChanged: (items) => setState(() => _langs = items),
          ),
          const SizedBox(height: AppSpacing.md),
          SkillChipEditor(
            label: 'Qiziqishlar',
            items: _interests,
            hintText: 'Masalan: Open Source',
            onChanged: (items) => setState(() => _interests = items),
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Saqlash',
            isLoading: state.isSaving,
            onPressed: () => _save(context),
          ),
        ],
      ),
    );
  }

  Future<void> _save(BuildContext context) async {
    final success = await ref
        .read(resumeControllerProvider.notifier)
        .updateSkills(
          ResumeSkills(skills: _skills, langs: _langs, interests: _interests),
        );
    if (!context.mounted) return;
    final state = ref.read(resumeControllerProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            success
                ? state.successMessage ?? 'Saqlandi.'
                : state.errorMessage ?? 'Saqlab bo‘lmadi.',
          ),
        ),
      ),
    );
  }
}
