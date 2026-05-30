import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_job_preferences.dart';
import '../controllers/resume_controller.dart';

class JobPreferencesScreen extends ConsumerStatefulWidget {
  const JobPreferencesScreen({super.key});

  @override
  ConsumerState<JobPreferencesScreen> createState() =>
      _JobPreferencesScreenState();
}

class _JobPreferencesScreenState extends ConsumerState<JobPreferencesScreen> {
  final _jobtype = TextEditingController();
  final _field = TextEditingController();
  final _location = TextEditingController();
  final _min = TextEditingController();
  final _max = TextEditingController();
  bool _remote = false;
  bool _filled = false;

  @override
  void dispose() {
    _jobtype.dispose();
    _field.dispose();
    _location.dispose();
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(resumeControllerProvider);
    final prefs = state.resume?.jobPreferences;
    if (prefs != null && !_filled) {
      _filled = true;
      _jobtype.text = prefs.jobtype;
      _field.text = prefs.field;
      _location.text = prefs.location;
      _min.text = prefs.min?.toString() ?? '';
      _max.text = prefs.max?.toString() ?? '';
      _remote = prefs.remote;
    }

    return TarmoqdaScaffold(
      title: 'Ish xohishlari',
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Ish xohishlari',
            subtitle: 'API qo‘llaydigan maydonlar: turi, soha, format, maosh.',
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(label: 'Ish turi', controller: _jobtype),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Soha', controller: _field),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Format', controller: _location),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: 'Minimal maosh',
            controller: _min,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: 'Maksimal maosh',
            controller: _max,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSpacing.md),
          SwitchListTile(
            value: _remote,
            onChanged: (value) => setState(() => _remote = value),
            title: Text(context.tr('Masofaviy ishga ochiqman')),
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
        .updateJobPreferences(
          ResumeJobPreferences(
            jobtype: _jobtype.text.trim(),
            field: _field.text.trim(),
            location: _location.text.trim(),
            min: int.tryParse(_min.text.trim()),
            max: int.tryParse(_max.text.trim()),
            remote: _remote,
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
  }
}
