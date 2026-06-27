import 'package:flutter/material.dart';

import '../../../core/theme/app_duration.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_tokens.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({
    super.key,
    this.onPressed,
    this.enabled = true,
  });

  final VoidCallback? onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ProductTokens.buttonWidth,
      height: ProductTokens.buttonHeight,
      child: FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.black,
          disabledBackgroundColor:
              Colors.grey.shade300,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              AppRadius.pill,
            ),
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: AppDuration.fast,
          style: AppTextStyles.bodySmall.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            letterSpacing: .3,
          ),
          child: const Text("ADD"),
        ),
      ),
    );
  }
}