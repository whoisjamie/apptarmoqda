import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_education.dart';
import '../controllers/resume_controller.dart';

class EditEducationScreen extends ConsumerStatefulWidget {
  const EditEducationScreen({this.index, super.key});

  final int? index;

  @override
  ConsumerState<EditEducationScreen> createState() =>
      _EditEducationScreenState();
}

class _EditEducationScreenState extends ConsumerState<EditEducationScreen> {
  final _school = TextEditingController();
  final _degree = TextEditingController();
  final _field = TextEditingController();
  final _start = TextEditingController();
  final _end = TextEditingController();
  final _grade = TextEditingController();
  final _desc = TextEditingController();
  bool _filled = false;

  @override
  void dispose() {
    _school.dispose();
    _degree.dispose();
    _field.dispose();
    _start.dispose();
    _end.dispose();
    _grade.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(resumeControllerProvider);
    final existing = _existingEducation(state.resume?.education);
    if (existing != null && !_filled) {
      _filled = true;
      _school.text = existing.school;
      _degree.text = existing.degree;
      _field.text = existing.field;
      _start.text = existing.start?.toString() ?? '';
      _end.text = existing.end?.toString() ?? '';
      _grade.text = existing.grade;
      _desc.text = existing.desc;
    }

    return TarmoqdaScaffold(
      title: widget.index == null ? 'Ta’lim qo‘shish' : 'Ta’limni tahrirlash',
      body: ListView(
        children: [
          AppTextField(label: 'O‘quv muassasasi', controller: _school),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Daraja', controller: _degree),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Yo‘nalish', controller: _field),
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
          AppTextField(label: 'Baho', controller: _grade),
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

  ResumeEducation? _existingEducation(List<ResumeEducation>? items) {
    final index = widget.index;
    if (items == null || index == null || index < 0 || index >= items.length) {
      return null;
    }
    return items[index];
  }

  Future<void> _save(BuildContext context, ResumeEducation? existing) async {
    final success = await ref
        .read(resumeControllerProvider.notifier)
        .upsertEducation(
          ResumeEducation(
            id: existing?.id ?? '',
            school: _school.text.trim(),
            degree: _degree.text.trim(),
            field: _field.text.trim(),
            start: int.tryParse(_start.text.trim()),
            end: int.tryParse(_end.text.trim()),
            grade: _grade.text.trim(),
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
