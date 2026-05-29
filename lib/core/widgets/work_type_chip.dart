import 'package:flutter/material.dart';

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
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}
