import 'package:flutter/material.dart';

import '../../../../../core/theme/app_text_styles.dart';

class PinInput extends StatelessWidget {
  const PinInput({
    super.key,
    required this.controller,
    required this.onChanged,
    this.enabled = true,
    this.errorText,
    this.autofocus = true,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final bool autofocus;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      enabled: enabled,
      keyboardType: TextInputType.number,
      obscureText: true,
      maxLength: 4,
      textAlign: TextAlign.center,
      style: AppTextStyles.headline2.copyWith(
        letterSpacing: 12,
      ),
      onChanged: onChanged,
      decoration: InputDecoration(
        counterText: "",
        hintText: "••••",
        errorText: errorText,
      ),
    );
  }
}