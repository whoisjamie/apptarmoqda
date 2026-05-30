import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';

class WorkTypeChip extends StatelessWidget {
  const WorkTypeChip({
    required this.label,
    this.icon = Icons.work_outline_rounded,
    super.key,
  });

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16),
      label: Text(context.trKnown(label)),
      visualDensity: VisualDensity.compact,
    );
  }
}
