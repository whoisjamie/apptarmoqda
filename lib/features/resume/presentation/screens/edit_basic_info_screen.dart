import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_basics.dart';
import '../controllers/resume_controller.dart';

class EditBasicInfoScreen extends ConsumerStatefulWidget {
  const EditBasicInfoScreen({super.key});

  @override
  ConsumerState<EditBasicInfoScreen> createState() =>
      _EditBasicInfoScreenState();
}

class _EditBasicInfoScreenState extends ConsumerState<EditBasicInfoScreen> {
  final _firstname = TextEditingController();
  final _lastname = TextEditingController();
  final _headline = TextEditingController();
  final _field = TextEditingController();
  final _region = TextEditingController();
  final _birthday = TextEditingController();
  final _address = TextEditingController();
  final _bio = TextEditingController();
  final _objective = TextEditingController();
  bool _filled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (ref.read(resumeControllerProvider).resume == null) {
        ref.read(resumeControllerProvider.notifier).load();
      }
    });
  }

  @override
  void dispose() {
    _firstname.dispose();
    _lastname.dispose();
    _headline.dispose();
    _field.dispose();
    _region.dispose();
    _birthday.dispose();
    _address.dispose();
    _bio.dispose();
    _objective.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(resumeControllerProvider);
    final basics = state.resume?.basics;
    if (basics != null && !_filled) {
      _filled = true;
      _firstname.text = basics.firstname;
      _lastname.text = basics.lastname;
      _headline.text = basics.headline;
      _field.text = basics.field;
      _region.text = basics.region;
      _birthday.text = basics.birthday?.toString() ?? '';
      _address.text = basics.address;
      _bio.text = basics.bio;
      _objective.text = basics.objective;
    }

    return TarmoqdaScaffold(
      title: 'Asosiy ma’lumotlar',
      body: state.resume == null
          ? const AppLoadingView(message: 'Profil yuklanmoqda...')
          : ListView(
              children: [
                const ScreenHeader(
                  title: 'Asosiy ma’lumotlar',
                  subtitle: 'Ism, lavozim, hudud va qisqa bio.',
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(label: 'Ism', controller: _firstname),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Familiya', controller: _lastname),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Headline', controller: _headline),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Soha', controller: _field),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Hudud', controller: _region),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: 'Tug‘ilgan yil',
                  controller: _birthday,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Manzil', controller: _address),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Bio', controller: _bio),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Maqsad', controller: _objective),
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
        .updateBasics(
          ResumeBasics(
            firstname: _firstname.text.trim(),
            lastname: _lastname.text.trim(),
            headline: _headline.text.trim(),
            field: _field.text.trim(),
            region: _region.text.trim(),
            birthday: int.tryParse(_birthday.text.trim()),
            address: _address.text.trim(),
            bio: _bio.text.trim(),
            objective: _objective.text.trim(),
          ),
        );
    if (!context.mounted) return;
    _showResult(context, success);
  }

  void _showResult(BuildContext context, bool success) {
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
