import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_text_field.dart';

class AppPhoneField extends StatelessWidget {
  const AppPhoneField({
    super.key,
    required this.controller,
    this.errorText,
    this.enabled = true,
    this.onChanged,
  });

  final TextEditingController controller;
  final String? errorText;
  final bool enabled;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      label: "Mobile Number",
      hint: "9876543210",
      keyboardType: TextInputType.phone,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
      ],
      textInputAction: TextInputAction.done,
      enabled: enabled,
      errorText: errorText,
      onChanged: onChanged,
      prefixIcon: const Padding(
        padding: EdgeInsets.only(left: 16, top: 14),
        child: Text("+91", style: TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }
}
