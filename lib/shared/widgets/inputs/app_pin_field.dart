import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';

class AppPinField extends StatelessWidget {
  const AppPinField({
    super.key,
    required this.controller,
    required this.onCompleted,
    this.onChanged,
    this.errorText,
    this.enabled = true,
  });

  final TextEditingController controller;
  final ValueChanged<String> onCompleted;
  final ValueChanged<String>? onChanged;
  final String? errorText;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = PinTheme(
      width: 68,
      height: 68,
      textStyle: AppTextStyles.headline2.copyWith(
        fontWeight: FontWeight.w700,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: AppColors.border,
          width: 1.2,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Pinput(
          controller: controller,
          enabled: enabled,
          length: 4,
          obscureText: true,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          defaultPinTheme: theme,
          separatorBuilder: (_) => const SizedBox(width: 12),

          focusedPinTheme: theme.copyDecorationWith(
            border: Border.all(
              color: AppColors.black,
              width: 2,
            ),
          ),

          submittedPinTheme: theme,

          errorPinTheme: theme.copyDecorationWith(
            border: Border.all(
              color: AppColors.error,
              width: 2,
            ),
          ),

          onChanged: onChanged,
          onCompleted: onCompleted,
        ),

        if (errorText != null) ...[
          const SizedBox(height: 8),

          Text(
            errorText!,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.error,
            ),
          ),
        ],
      ],
    );
  }
}