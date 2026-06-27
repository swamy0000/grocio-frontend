import 'package:flutter/material.dart';

import '../../../../../core/theme/app_text_styles.dart';

class PhoneInput extends StatelessWidget {
  const PhoneInput({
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
      enableSuggestions: false,
      autocorrect: false,
      controller: controller,
      autofocus: autofocus,
      enabled: enabled,
      keyboardType: TextInputType.phone,
      maxLength: 10,
      onChanged: onChanged,
      style: AppTextStyles.bodyLarge,
      decoration: InputDecoration(
        prefixText: "+91 ",
        counterText: "",
        hintText: "Enter mobile number",
        errorText: errorText,
      ),
    );
  }
}
