import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/resume_controller.dart';
import '../widgets/upload_resume_card.dart';

class ResumeUploadScreen extends ConsumerWidget {
  const ResumeUploadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(resumeControllerProvider);
    final resume = state.resume;

    return TarmoqdaScaffold(
      title: 'Rezyume fayli',
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Rezyume yuklash',
            subtitle: 'PDF, DOC yoki DOCX faylni yuklang. Maksimal hajm 5MB.',
          ),
          const SizedBox(height: AppSpacing.lg),
          UploadResumeCard(
            resumeFileUrl: resume?.resumeFileUrl ?? '',
            isUploading: state.isUploadingResume,
            onUploadTap: () => _pickResume(context, ref),
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppWarningBanner(
            title: 'CV parsing yo‘q',
            message:
                'Bu bosqichda fayl faqat yuklanadi yoki almashtiriladi. Avtomatik tahlil qo‘shilmagan.',
          ),
        ],
      ),
    );
  }

  Future<void> _pickResume(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'doc', 'docx'],
    );
    final file = result?.files.single;
    final path = file?.path;
    if (file == null || path == null) {
      AppLogger.debug('Resume picker cancelled');
      return;
    }
    AppLogger.debug(
      'Resume file selected',
      fields: {'extension': file.extension, 'sizeBytes': file.size},
    );

    final success = await ref
        .read(resumeControllerProvider.notifier)
        .uploadResumeFile(
          filePath: path,
          fileName: file.name,
          sizeBytes: file.size,
        );
    AppLogger.debug('Resume upload completed', fields: {'success': success});
    if (!context.mounted) return;
    final state = ref.read(resumeControllerProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            success
                ? state.successMessage ?? 'Fayl yuklandi.'
                : state.errorMessage ?? 'Fayl yuklanmadi.',
          ),
        ),
      ),
    );
  }
}
