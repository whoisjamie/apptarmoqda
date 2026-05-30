import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/localization/app_localizations.dart';

class AppPhoneField extends StatelessWidget {
  const AppPhoneField({
    this.controller,
    this.validator,
    this.onChanged,
    this.textInputAction,
    super.key,
  });

  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      textInputAction: textInputAction,
      validator: validator == null
          ? null
          : (value) {
              final message = validator!(value);
              return message == null ? null : context.tr(message);
            },
      onChanged: onChanged,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(9),
      ],
      decoration: InputDecoration(
        labelText: context.tr('Telefon raqam'),
        hintText: '90 123 45 67',
        prefixText: '+998 ',
        prefixIcon: const Icon(Icons.phone_iphone_rounded),
      ),
    );
  }
}
