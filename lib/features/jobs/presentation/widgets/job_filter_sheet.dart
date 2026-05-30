import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/job_search_query.dart';

class JobFilterSheet extends StatefulWidget {
  const JobFilterSheet({required this.initialQuery, super.key});

  final JobSearchQuery initialQuery;

  @override
  State<JobFilterSheet> createState() => _JobFilterSheetState();
}

class _JobFilterSheetState extends State<JobFilterSheet> {
  late String? _type = widget.initialQuery.type;
  late String? _location = widget.initialQuery.location;
  late String? _experienceLevel = widget.initialQuery.experienceLevel;
  late final _regionController = TextEditingController(
    text: widget.initialQuery.region?.toString() ?? '',
  );
  late final _fieldController = TextEditingController(
    text: widget.initialQuery.field?.toString() ?? '',
  );
  late final _salaryMinController = TextEditingController(
    text: widget.initialQuery.salaryMin?.toString() ?? '',
  );
  late final _salaryMaxController = TextEditingController(
    text: widget.initialQuery.salaryMax?.toString() ?? '',
  );

  @override
  void dispose() {
    _regionController.dispose();
    _fieldController.dispose();
    _salaryMinController.dispose();
    _salaryMaxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheetContainer(
      title: 'Filtrlar',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _DropdownField(
            label: 'Ish turi',
            value: _type,
            options: const {
              'fulltime': 'To‘liq stavka',
              'parttime': 'Yarim stavka',
              'contract': 'Shartnoma',
              'freelance': 'Freelance',
              'internship': 'Amaliyot',
            },
            onChanged: (value) => setState(() => _type = value),
          ),
          const SizedBox(height: AppSpacing.md),
          _DropdownField(
            label: 'Ish formati',
            value: _location,
            options: const {
              'onsite': 'Ofisda',
              'remote': 'Masofadan',
              'hybrid': 'Hybrid',
            },
            onChanged: (value) => setState(() => _location = value),
          ),
          const SizedBox(height: AppSpacing.md),
          _DropdownField(
            label: 'Tajriba darajasi',
            value: _experienceLevel,
            options: const {
              'junior': 'Junior',
              'mid': 'Middle',
              'senior': 'Senior',
              'lead': 'Lead',
            },
            onChanged: (value) => setState(() => _experienceLevel = value),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _NumberField(
                  controller: _regionController,
                  label: 'Region ID',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _NumberField(
                  controller: _fieldController,
                  label: 'Soha ID',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _NumberField(
                  controller: _salaryMinController,
                  label: 'Min maosh',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _NumberField(
                  controller: _salaryMaxController,
                  label: 'Max maosh',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  label: 'Tozalash',
                  onPressed: () {
                    Navigator.of(context).pop(
                      widget.initialQuery.copyWith(
                        clearType: true,
                        clearLocation: true,
                        clearExperienceLevel: true,
                        clearRegion: true,
                        clearField: true,
                        clearSalaryMin: true,
                        clearSalaryMax: true,
                        page: 1,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: PrimaryButton(
                  label: 'Qo‘llash',
                  onPressed: () {
                    Navigator.of(context).pop(
                      widget.initialQuery.copyWith(
                        type: _type,
                        clearType: _type == null,
                        location: _location,
                        clearLocation: _location == null,
                        experienceLevel: _experienceLevel,
                        clearExperienceLevel: _experienceLevel == null,
                        region: _intOrNull(_regionController.text),
                        clearRegion: _regionController.text.trim().isEmpty,
                        field: _intOrNull(_fieldController.text),
                        clearField: _fieldController.text.trim().isEmpty,
                        salaryMin: _intOrNull(_salaryMinController.text),
                        clearSalaryMin: _salaryMinController.text
                            .trim()
                            .isEmpty,
                        salaryMax: _intOrNull(_salaryMaxController.text),
                        clearSalaryMax: _salaryMaxController.text
                            .trim()
                            .isEmpty,
                        page: 1,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  int? _intOrNull(String value) {
    return int.tryParse(value.trim());
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final Map<String, String> options;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(labelText: context.tr(label)),
      items: [
        DropdownMenuItem<String>(
          value: null,
          child: Text(context.tr('Hammasi')),
        ),
        ...options.entries.map(
          (entry) => DropdownMenuItem(
            value: entry.key,
            child: Text(context.tr(entry.value)),
          ),
        ),
      ],
      onChanged: onChanged,
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({required this.controller, required this.label});

  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: context.tr(label)),
    );
  }
}
