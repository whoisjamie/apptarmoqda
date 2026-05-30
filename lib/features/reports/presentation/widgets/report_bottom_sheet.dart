import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/report_category.dart';
import '../../domain/entities/report_target_type.dart';
import '../controllers/report_controller.dart';
import 'report_reason_selector.dart';

class ReportBottomSheet extends ConsumerStatefulWidget {
  const ReportBottomSheet({
    required this.targetId,
    required this.targetType,
    super.key,
  });

  final String targetId;
  final ReportTargetType targetType;

  @override
  ConsumerState<ReportBottomSheet> createState() => _ReportBottomSheetState();
}

class _ReportBottomSheetState extends ConsumerState<ReportBottomSheet> {
  final _reasonController = TextEditingController();
  ReportCategory _category = ReportCategory.scam;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reportControllerProvider);

    return AppBottomSheetContainer(
      title: 'Shikoyat yuborish',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppInfoBanner(
            title: widget.targetType.label,
            message:
                'Hisobot TARMOQDA jamoasiga yuboriladi va ko‘rib chiqiladi.',
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            context.tr('Sabab'),
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          ReportReasonSelector(
            selected: _category,
            onChanged: (value) => setState(() => _category = value),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            label: 'Izoh',
            hintText: 'Nima sababdan shikoyat qilyapsiz?',
            controller: _reasonController,
          ),
          if (state.errorMessage != null) ...[
            const SizedBox(height: AppSpacing.md),
            AppWarningBanner(title: 'Xatolik', message: state.errorMessage!),
          ],
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Yuborish',
            icon: Icons.flag_outlined,
            isLoading: state.isSubmitting,
            onPressed: () async {
              final submitted = await ref
                  .read(reportControllerProvider.notifier)
                  .submit(
                    targetId: widget.targetId,
                    targetType: widget.targetType,
                    category: _category,
                    reason: _reasonController.text,
                  );
              if (!context.mounted || !submitted) return;
              Navigator.of(context).pop(true);
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          SecondaryButton(
            label: 'Bekor qilish',
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    );
  }
}
