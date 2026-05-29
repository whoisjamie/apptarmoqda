import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppOtpField extends StatelessWidget {
  const AppOtpField({
    this.controller,
    this.validator,
    this.onChanged,
    super.key,
  });

  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      textAlign: TextAlign.center,
      validator: validator,
      onChanged: onChanged,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(6),
      ],
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        letterSpacing: 12,
        fontWeight: FontWeight.w800,
      ),
      decoration: const InputDecoration(
        labelText: 'Tasdiqlash kodi',
        hintText: '000000',
        counterText: '',
        prefixIcon: Icon(Icons.password_rounded),
      ),
      maxLength: 6,
    );
  }
}
