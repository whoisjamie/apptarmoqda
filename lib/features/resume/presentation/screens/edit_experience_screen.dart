import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_experience.dart';
import '../controllers/resume_controller.dart';

class EditExperienceScreen extends ConsumerStatefulWidget {
  const EditExperienceScreen({this.index, super.key});

  final int? index;

  @override
  ConsumerState<EditExperienceScreen> createState() =>
      _EditExperienceScreenState();
}

class _EditExperienceScreenState extends ConsumerState<EditExperienceScreen> {
  final _title = TextEditingController();
  final _company = TextEditingController();
  final _location = TextEditingController();
  final _start = TextEditingController();
  final _end = TextEditingController();
  final _desc = TextEditingController();
  bool _current = false;
  bool _filled = false;

  @override
  void dispose() {
    _title.dispose();
    _company.dispose();
    _location.dispose();
    _start.dispose();
    _end.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(resumeControllerProvider);
    final existing = _existingExperience(state.resume?.experience);
    if (existing != null && !_filled) {
      _filled = true;
      _title.text = existing.title;
      _company.text = existing.company;
      _location.text = existing.location;
      _start.text = existing.start?.toString() ?? '';
      _end.text = existing.end?.toString() ?? '';
      _current = existing.current;
      _desc.text = existing.desc;
    }

    return TarmoqdaScaffold(
      title: widget.index == null ? 'Tajriba qo‘shish' : 'Tajribani tahrirlash',
      body: ListView(
        children: [
          AppTextField(label: 'Lavozim', controller: _title),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Kompaniya', controller: _company),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Joylashuv', controller: _location),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: 'Boshlanish yili',
            controller: _start,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: 'Tugash yili',
            controller: _end,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSpacing.md),
          SwitchListTile(
            value: _current,
            onChanged: (value) => setState(() => _current = value),
            title: Text(context.tr('Hozir ham ishlayman')),
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Tavsif', controller: _desc),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Saqlash',
            isLoading: state.isSaving,
            onPressed: () => _save(context, existing),
          ),
        ],
      ),
    );
  }

  ResumeExperience? _existingExperience(List<ResumeExperience>? items) {
    final index = widget.index;
    if (items == null || index == null || index < 0 || index >= items.length) {
      return null;
    }
    return items[index];
  }

  Future<void> _save(BuildContext context, ResumeExperience? existing) async {
    final success = await ref
        .read(resumeControllerProvider.notifier)
        .upsertExperience(
          ResumeExperience(
            id: existing?.id ?? '',
            title: _title.text.trim(),
            company: _company.text.trim(),
            location: _location.text.trim(),
            start: int.tryParse(_start.text.trim()),
            end: int.tryParse(_end.text.trim()),
            current: _current,
            desc: _desc.text.trim(),
          ),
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
    if (success && context.mounted) Navigator.of(context).pop();
  }
}
