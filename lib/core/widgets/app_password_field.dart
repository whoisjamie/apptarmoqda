import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';

class AppPasswordField extends StatefulWidget {
  const AppPasswordField({
    this.controller,
    this.label = 'Parol',
    this.validator,
    this.onChanged,
    this.textInputAction,
    super.key,
  });

  final TextEditingController? controller;
  final String label;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscureText,
      validator: widget.validator == null
          ? null
          : (value) {
              final message = widget.validator!(value);
              return message == null ? null : context.tr(message);
            },
      onChanged: widget.onChanged,
      textInputAction: widget.textInputAction,
      decoration: InputDecoration(
        labelText: context.tr(widget.label),
        prefixIcon: const Icon(Icons.lock_outline_rounded),
        suffixIcon: IconButton(
          tooltip: context.tr(
            _obscureText ? 'Parolni ko‘rsatish' : 'Parolni yashirish',
          ),
          onPressed: () {
            setState(() => _obscureText = !_obscureText);
          },
          icon: Icon(
            _obscureText
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
        ),
      ),
    );
  }
}
