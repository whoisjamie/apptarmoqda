import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../controllers/resume_controller.dart';
import '../widgets/job_preferences_card.dart';
import '../widgets/profile_header.dart';
import '../widgets/resume_section_card.dart';
import '../widgets/upload_resume_card.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        showAppBar: false,
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }

    if (!authState.isAuthenticated) {
      return const _GuestProfileView();
    }

    return const _AuthenticatedProfileView();
  }
}

class _AuthenticatedProfileView extends ConsumerStatefulWidget {
  const _AuthenticatedProfileView();

  @override
  ConsumerState<_AuthenticatedProfileView> createState() =>
      _AuthenticatedProfileViewState();
}

class _AuthenticatedProfileViewState
    extends ConsumerState<_AuthenticatedProfileView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(resumeControllerProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(resumeControllerProvider);
    final resume = state.resume;

    return TarmoqdaScaffold(
      showAppBar: false,
      body: Builder(
        builder: (context) {
          if (state.isLoading && resume == null) {
            return const AppLoadingView(message: 'Profil yuklanmoqda...');
          }

          if (state.errorMessage != null && resume == null) {
            return AppErrorView(
              message: state.errorMessage!,
              onRetry: ref.read(resumeControllerProvider.notifier).load,
            );
          }

          if (resume == null) {
            return const AppEmptyState(
              title: 'Profil topilmadi',
              message: 'Profil ma’lumotlarini yuklab bo‘lmadi.',
              icon: Icons.person_off_outlined,
            );
          }

          return RefreshIndicator(
            onRefresh: ref.read(resumeControllerProvider.notifier).load,
            child: ListView(
              children: [
                ProfileHeader(
                  resume: resume,
                  isUploadingAvatar: state.isUploadingAvatar,
                  onAvatarTap: _pickAvatar,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppCard(child: ProfileCompletionBar(value: resume.completion)),
                const SizedBox(height: AppSpacing.lg),
                UploadResumeCard(
                  resumeFileUrl: resume.resumeFileUrl,
                  isUploading: state.isUploadingResume,
                  onUploadTap: () => context.push(RoutePaths.resumeUpload),
                ),
                const SizedBox(height: AppSpacing.sectionGap),
                const SectionHeader(title: 'Profil bo‘limlari'),
                const SizedBox(height: AppSpacing.md),
                ResumeSectionCard(
                  icon: Icons.badge_outlined,
                  title: 'Asosiy ma’lumotlar',
                  subtitle: resume.basics.headline.isEmpty
                      ? 'Ism, headline, hudud va bio'
                      : resume.basics.headline,
                  onTap: () => context.push(RoutePaths.profileEditBasic),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.contact_phone_outlined,
                  title: 'Aloqa',
                  subtitle: resume.contact.phone.isEmpty
                      ? 'Telefon va ijtimoiy havolalar'
                      : resume.contact.phone,
                  onTap: () => context.push(RoutePaths.profileContact),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.work_outline_rounded,
                  title: 'Tajriba',
                  subtitle: '${resume.experience.length} ta tajriba',
                  onTap: () => context.push(RoutePaths.profileExperience),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.school_outlined,
                  title: 'Ta’lim',
                  subtitle: '${resume.education.length} ta ta’lim',
                  onTap: () => context.push(RoutePaths.profileEducation),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.psychology_outlined,
                  title: 'Ko‘nikmalar va tillar',
                  subtitle: '${resume.skills.skills.length} ta ko‘nikma',
                  onTap: () => context.push(RoutePaths.profileSkills),
                ),
                const SizedBox(height: AppSpacing.sm),
                JobPreferencesCard(
                  preferences: resume.jobPreferences,
                  onTap: () => context.push(RoutePaths.profileJobPreferences),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.assignment_outlined,
                  title: 'Arizalar',
                  subtitle: 'Yuborilgan arizalarni kuzatish',
                  onTap: () => context.push(RoutePaths.applications),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.event_available_outlined,
                  title: 'Suhbatlar',
                  subtitle: 'Rejalashtirilgan suhbatlar',
                  onTap: () => context.push(RoutePaths.interviews),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.notifications_none_rounded,
                  title: 'Bildirishnomalar',
                  subtitle: 'TARMOQDA yangiliklari va eslatmalari',
                  onTap: () => context.push(RoutePaths.notifications),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.shield_outlined,
                  title: 'Xavfsizlik',
                  subtitle: 'Ish qidirishda xavfsizlik qoidalari',
                  onTap: () => context.push(RoutePaths.safety),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.flag_outlined,
                  title: 'Hisobotlarim',
                  subtitle: 'Yuborilgan shikoyatlar holati',
                  onTap: () => context.push(RoutePaths.reports),
                ),
                const SizedBox(height: AppSpacing.sm),
                ResumeSectionCard(
                  icon: Icons.settings_outlined,
                  title: 'Sozlamalar',
                  subtitle: 'Til, akkaunt va yordam bo‘limlari',
                  onTap: () => context.push(RoutePaths.settings),
                ),
                const SizedBox(height: AppSpacing.lg),
                DangerButton(
                  label: 'Chiqish',
                  icon: Icons.logout_rounded,
                  onPressed: () async {
                    await ref.read(authControllerProvider.notifier).signOut();
                    if (context.mounted) {
                      context.go(RoutePaths.auth);
                    }
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _pickAvatar() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['jpg', 'jpeg', 'png', 'webp'],
    );
    final file = result?.files.single;
    final path = file?.path;
    if (file == null || path == null) {
      AppLogger.debug('Avatar picker cancelled');
      return;
    }
    AppLogger.debug(
      'Avatar file selected',
      fields: {'extension': file.extension, 'sizeBytes': file.size},
    );

    final success = await ref
        .read(resumeControllerProvider.notifier)
        .uploadAvatar(
          filePath: path,
          fileName: file.name,
          sizeBytes: file.size,
        );
    AppLogger.debug('Avatar upload completed', fields: {'success': success});
    if (!mounted) {
      return;
    }
    final state = ref.read(resumeControllerProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            success
                ? 'Avatar yuklandi.'
                : state.errorMessage ?? 'Avatar yuklanmadi.',
          ),
        ),
      ),
    );
  }
}

class _GuestProfileView extends StatelessWidget {
  const _GuestProfileView();

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      showAppBar: false,
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Profil',
            subtitle: 'Rezyume va ish xohishlaringizni boshqaring.',
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          const AppEmptyState(
            title: 'Profilni ko‘rish uchun tizimga kiring',
            message:
                'Rezyume, aloqa va ish xohishlarini tahrirlash uchun akkaunt kerak.',
            icon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Kirish',
            icon: Icons.login_rounded,
            onPressed: () => context.go(RoutePaths.signIn),
          ),
          const SizedBox(height: AppSpacing.sm),
          SecondaryButton(
            label: 'Ish qidirish',
            icon: Icons.search_rounded,
            onPressed: () => context.go(RoutePaths.search),
          ),
        ],
      ),
    );
  }
}
