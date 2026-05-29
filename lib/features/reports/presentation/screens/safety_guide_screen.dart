import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../widgets/safety_guide_card.dart';

class SafetyGuideScreen extends StatelessWidget {
  const SafetyGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      title: 'Xavfsizlik',
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Xavfsiz ish qidirish',
            subtitle: 'Shubhali holatlarda TARMOQDA orqali xabar qiling.',
          ),
          const SizedBox(height: AppSpacing.lg),
          const SafetyGuideCard(),
          const SizedBox(height: AppSpacing.lg),
          const AppWarningBanner(
            title: 'Muhim eslatma',
            message:
                'Ish beruvchi pul, karta raqami yoki maxfiy hujjat so‘rasa, ehtiyot bo‘ling.',
          ),
        ],
      ),
    );
  }
}
