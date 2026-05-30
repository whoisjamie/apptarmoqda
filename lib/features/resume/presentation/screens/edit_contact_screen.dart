import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_contact.dart';
import '../controllers/resume_controller.dart';

class EditContactScreen extends ConsumerStatefulWidget {
  const EditContactScreen({super.key});

  @override
  ConsumerState<EditContactScreen> createState() => _EditContactScreenState();
}

class _EditContactScreenState extends ConsumerState<EditContactScreen> {
  final _phone = TextEditingController();
  final _telegram = TextEditingController();
  final _github = TextEditingController();
  final _linkedin = TextEditingController();
  final _web = TextEditingController();
  final _x = TextEditingController();
  final _ig = TextEditingController();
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
    _phone.dispose();
    _telegram.dispose();
    _github.dispose();
    _linkedin.dispose();
    _web.dispose();
    _x.dispose();
    _ig.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(resumeControllerProvider);
    final contact = state.resume?.contact;
    if (contact != null && !_filled) {
      _filled = true;
      _phone.text = contact.phone.replaceFirst('+998', '');
      _telegram.text = contact.telegram;
      _github.text = contact.github;
      _linkedin.text = contact.linkedin;
      _web.text = contact.web;
      _x.text = contact.x;
      _ig.text = contact.ig;
    }

    return TarmoqdaScaffold(
      title: 'Aloqa',
      body: state.resume == null
          ? const AppLoadingView(message: 'Profil yuklanmoqda...')
          : ListView(
              children: [
                const ScreenHeader(
                  title: 'Aloqa',
                  subtitle: 'Telefon va professional havolalar.',
                ),
                const SizedBox(height: AppSpacing.lg),
                AppPhoneField(controller: _phone),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Telegram', controller: _telegram),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'GitHub', controller: _github),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'LinkedIn', controller: _linkedin),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Web', controller: _web),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'X', controller: _x),
                const SizedBox(height: AppSpacing.md),
                AppTextField(label: 'Instagram', controller: _ig),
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
    final phone = _phone.text.trim();
    final success = await ref
        .read(resumeControllerProvider.notifier)
        .updateContact(
          ResumeContact(
            phone: phone.isEmpty ? '' : '+998$phone',
            telegram: _telegram.text.trim(),
            github: _github.text.trim(),
            linkedin: _linkedin.text.trim(),
            web: _web.text.trim(),
            x: _x.text.trim(),
            ig: _ig.text.trim(),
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
