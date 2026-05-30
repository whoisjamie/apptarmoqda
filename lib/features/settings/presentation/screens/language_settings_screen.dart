import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/app_language.dart';
import '../controllers/settings_controller.dart';
import '../widgets/language_option_tile.dart';

class LanguageSettingsScreen extends ConsumerStatefulWidget {
  const LanguageSettingsScreen({super.key});

  @override
  ConsumerState<LanguageSettingsScreen> createState() =>
      _LanguageSettingsScreenState();
}

class _LanguageSettingsScreenState
    extends ConsumerState<LanguageSettingsScreen> {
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

    return TarmoqdaScaffold(
      title: 'Til',
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Ilova tili',
            subtitle: 'Asosiy interfeys tilini tanlang.',
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppInfoBanner(
            title: 'Til darhol yangilanadi',
            message: 'Tanlangan til shu qurilmada saqlanadi.',
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final language in AppLanguage.values)
                  LanguageOptionTile(
                    language: language,
                    selected: state.settings.language == language,
                    onTap: state.isSaving
                        ? () {}
                        : () => _selectLanguage(context, ref, language),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectLanguage(
    BuildContext context,
    WidgetRef ref,
    AppLanguage language,
  ) async {
    final saved = await ref
        .read(settingsControllerProvider.notifier)
        .updateLanguage(language);
    if (!context.mounted || !saved) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('Til sozlamasi saqlandi.'))),
    );
  }
}
