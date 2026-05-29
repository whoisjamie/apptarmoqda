import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
      validator: validator,
      onChanged: onChanged,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(9),
      ],
      decoration: const InputDecoration(
        labelText: 'Telefon raqam',
        hintText: '90 123 45 67',
        prefixText: '+998 ',
        prefixIcon: Icon(Icons.phone_iphone_rounded),
      ),
    );
  }
}
