import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/resume_controller.dart';
import '../widgets/education_card.dart';

class EducationListScreen extends ConsumerWidget {
  const EducationListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(resumeControllerProvider);
    final items = state.resume?.education ?? const [];

    return TarmoqdaScaffold(
      title: 'Ta’lim',
      body: ListView(
        children: [
          ScreenHeader(
            title: 'Ta’lim',
            subtitle: '${items.length} ta ta’lim ma’lumoti.',
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Ta’lim qo‘shish',
            icon: Icons.add_rounded,
            onPressed: () => context.push(RoutePaths.profileEducationEdit()),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (items.isEmpty)
            const AppEmptyState(
              title: 'Ta’lim qo‘shilmagan',
              message: 'Universitet, kurs yoki sertifikatlarni kiriting.',
              icon: Icons.school_outlined,
            )
          else
            ...items.indexed.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: EducationCard(
                  education: entry.$2,
                  onEdit: () => context.push(
                    RoutePaths.profileEducationEdit(index: entry.$1),
                  ),
                  onDelete: () => _confirmDelete(context, ref, entry.$1),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    int index,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.tr('Ta’limni o‘chirish')),
        content: Text(
          context.tr(
            'Bu ta’lim ma’lumoti rezyumedan o‘chiriladi. Davom etasizmi?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.tr('Bekor qilish')),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.tr('O‘chirish')),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final success = await ref
        .read(resumeControllerProvider.notifier)
        .deleteEducationAt(index);
    if (!context.mounted) return;
    final state = ref.read(resumeControllerProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            success
                ? state.successMessage ?? 'O‘chirildi.'
                : state.errorMessage ?? 'O‘chirib bo‘lmadi.',
          ),
        ),
      ),
    );
  }
}
