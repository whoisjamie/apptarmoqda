import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class SkillChipEditor extends StatefulWidget {
  const SkillChipEditor({
    required this.label,
    required this.items,
    required this.onChanged,
    this.hintText = 'Qiymat kiriting',
    super.key,
  });

  final String label;
  final List<String> items;
  final ValueChanged<List<String>> onChanged;
  final String hintText;

  @override
  State<SkillChipEditor> createState() => _SkillChipEditorState();
}

class _SkillChipEditorState extends State<SkillChipEditor> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr(widget.label),
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              ...widget.items.map(
                (item) => InputChip(
                  label: Text(item),
                  onDeleted: () => _remove(item),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  label: widget.hintText,
                  controller: _controller,
                  textInputAction: TextInputAction.done,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              IconButton.filled(
                tooltip: context.tr('Qo‘shish'),
                onPressed: _add,
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _add() {
    final value = _controller.text.trim();
    if (value.isEmpty || widget.items.contains(value)) {
      return;
    }
    widget.onChanged([...widget.items, value]);
    _controller.clear();
  }

  void _remove(String value) {
    widget.onChanged(widget.items.where((item) => item != value).toList());
  }
}
