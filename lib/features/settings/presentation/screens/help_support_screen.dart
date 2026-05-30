import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../widgets/settings_section.dart';
import '../widgets/settings_tile.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      title: 'Yordam',
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Yordam va qo‘llab-quvvatlash',
            subtitle: 'Ko‘p uchraydigan savollar va xavfsizlik havolalari.',
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppInfoBanner(
            title: 'Qo‘llab-quvvatlash',
            message:
                'Alohida support ticket API mavjud emas. Hozircha xavfsizlik hisobotlaridan foydalaning.',
          ),
          const SizedBox(height: AppSpacing.lg),
          SettingsSection(
            title: 'Tez-tez so‘raladigan savollar',
            children: const [
              SettingsTile(
                icon: Icons.help_outline_rounded,
                title: 'Vakansiyani qanday saqlayman?',
                subtitle: 'Vakansiya kartasidagi saqlash belgisini bosing.',
              ),
              SettingsTile(
                icon: Icons.assignment_outlined,
                title: 'Arizalarim qayerda?',
                subtitle: 'Profil yoki bosh sahifadagi Arizalar bo‘limida.',
              ),
              SettingsTile(
                icon: Icons.verified_user_outlined,
                title: 'Tasdiqlangan kompaniya nima?',
                subtitle: 'Tekshiruvdan o‘tgan kompaniya profili.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          SettingsSection(
            title: 'Bog‘lanish',
            children: [
              SettingsTile(
                icon: Icons.shield_outlined,
                title: 'Muammo haqida xabar berish',
                subtitle: 'Xavfsizlik qo‘llanmasini ochish',
                onTap: () => context.push(RoutePaths.safety),
              ),
              SettingsTile(
                icon: Icons.flag_outlined,
                title: 'Mening hisobotlarim',
                onTap: () => context.push(RoutePaths.reports),
              ),
              SettingsTile(
                icon: Icons.send_outlined,
                title: 'Telegram yordam',
                subtitle: 'Keyingi versiyada qo‘shiladi',
                onTap: () => _showFutureMessage(context),
              ),
              SettingsTile(
                icon: Icons.support_agent_outlined,
                title: 'Support bilan bog‘lanish',
                subtitle: 'Keyingi versiyada qo‘shiladi',
                onTap: () => _showFutureMessage(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showFutureMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.tr('Bu imkoniyat keyingi versiyada qo‘shiladi.')),
      ),
    );
  }
}
