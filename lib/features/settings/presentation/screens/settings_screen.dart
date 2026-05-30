import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../domain/repositories/settings_local_repository.dart';
import '../controllers/settings_controller.dart';
import '../widgets/settings_section.dart';
import '../widgets/settings_tile.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(settingsControllerProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(settingsControllerProvider);
    final authState = ref.watch(authControllerProvider);
    final settings = state.settings;

    return TarmoqdaScaffold(
      title: 'Sozlamalar',
      body: state.isLoading
          ? const AppLoadingView(message: 'Sozlamalar yuklanmoqda...')
          : ListView(
              children: [
                const ScreenHeader(
                  title: 'Sozlamalar',
                  subtitle: 'Ilova va akkaunt sozlamalarini boshqaring.',
                ),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppWarningBanner(
                    title: 'Sozlama xatosi',
                    message: state.errorMessage!,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                SettingsSection(
                  title: 'Akkaunt',
                  children: [
                    SettingsTile(
                      icon: Icons.manage_accounts_outlined,
                      title: 'Akkaunt va sessiya',
                      subtitle: authState.isAuthenticated
                          ? 'Faol sessiya ma’lumotlari'
                          : 'Tizimga kirish talab qilinadi',
                      onTap: () => context.push(RoutePaths.settingsAccount),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sectionGap),
                SettingsSection(
                  title: 'Til',
                  children: [
                    SettingsTile(
                      icon: Icons.language_rounded,
                      title: 'Ilova tili',
                      subtitle: settings.language.label,
                      onTap: () => context.push(RoutePaths.settingsLanguage),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sectionGap),
                SettingsSection(
                  title: 'Bildirishnomalar',
                  subtitle:
                      'Bu tanlovlar hozircha faqat shu qurilmada saqlanadi.',
                  children: [
                    SettingsTile(
                      icon: Icons.notifications_none_rounded,
                      title: 'Bildirishnomalar ro‘yxati',
                      onTap: () => context.push(RoutePaths.notifications),
                    ),
                    SettingsTile(
                      icon: Icons.chat_bubble_outline_rounded,
                      title: 'Yangi xabarlar',
                      trailing: Switch(
                        value: settings.newMessagesEnabled,
                        onChanged: state.isSaving
                            ? null
                            : (value) => _updateNotification(
                                NotificationPreference.newMessages,
                                value,
                              ),
                      ),
                    ),
                    SettingsTile(
                      icon: Icons.assignment_outlined,
                      title: 'Ariza yangiliklari',
                      trailing: Switch(
                        value: settings.applicationUpdatesEnabled,
                        onChanged: state.isSaving
                            ? null
                            : (value) => _updateNotification(
                                NotificationPreference.applicationUpdates,
                                value,
                              ),
                      ),
                    ),
                    SettingsTile(
                      icon: Icons.event_available_outlined,
                      title: 'Suhbat eslatmalari',
                      trailing: Switch(
                        value: settings.interviewRemindersEnabled,
                        onChanged: state.isSaving
                            ? null
                            : (value) => _updateNotification(
                                NotificationPreference.interviewReminders,
                                value,
                              ),
                      ),
                    ),
                    SettingsTile(
                      icon: Icons.shield_outlined,
                      title: 'Xavfsizlik eslatmalari',
                      trailing: Switch(
                        value: settings.safetyNoticesEnabled,
                        onChanged: state.isSaving
                            ? null
                            : (value) => _updateNotification(
                                NotificationPreference.safetyNotices,
                                value,
                              ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sectionGap),
                SettingsSection(
                  title: 'Yordam',
                  children: [
                    SettingsTile(
                      icon: Icons.help_outline_rounded,
                      title: 'Yordam va qo‘llab-quvvatlash',
                      onTap: () => context.push(RoutePaths.settingsHelp),
                    ),
                    SettingsTile(
                      icon: Icons.shield_outlined,
                      title: 'Xavfsizlik qo‘llanmasi',
                      onTap: () => context.push(RoutePaths.safety),
                    ),
                    SettingsTile(
                      icon: Icons.flag_outlined,
                      title: 'Mening hisobotlarim',
                      onTap: () => context.push(RoutePaths.reports),
                    ),
                    const SettingsTile(
                      icon: Icons.policy_outlined,
                      title: 'Shartlar va maxfiylik',
                      subtitle: 'Keyingi versiyada qo‘shiladi',
                      enabled: false,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sectionGap),
                SettingsSection(
                  title: 'Ilova qo‘llanmasi',
                  subtitle: 'Bu belgi faqat qurilmada saqlanadi.',
                  children: [
                    SettingsTile(
                      icon: Icons.tips_and_updates_outlined,
                      title: 'Boshlang‘ich qo‘llanma ko‘rilgan',
                      trailing: Switch(
                        value: settings.onboardingCompleted,
                        onChanged: state.isSaving
                            ? null
                            : (value) => ref
                                  .read(settingsControllerProvider.notifier)
                                  .updateOnboardingCompleted(value: value),
                      ),
                    ),
                  ],
                ),
                if (authState.isAuthenticated) ...[
                  const SizedBox(height: AppSpacing.sectionGap),
                  DangerButton(
                    label: 'Tizimdan chiqish',
                    icon: Icons.logout_rounded,
                    onPressed: () async {
                      await ref.read(authControllerProvider.notifier).signOut();
                      if (context.mounted) context.go(RoutePaths.auth);
                    },
                  ),
                ],
              ],
            ),
    );
  }

  Future<void> _updateNotification(
    NotificationPreference preference,
    bool value,
  ) async {
    final saved = await ref
        .read(settingsControllerProvider.notifier)
        .updateNotificationPreference(preference: preference, value: value);
    if (!mounted || !saved) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('Bildirishnoma sozlamasi saqlandi.'))),
    );
  }
}
