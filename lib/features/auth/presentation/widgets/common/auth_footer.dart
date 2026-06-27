import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({
    super.key,
    this.onTermsTap,
    this.onPrivacyTap,
  });

  final VoidCallback? onTermsTap;
  final VoidCallback? onPrivacyTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textSecondary,
          ),
          children: [
            const TextSpan(
              text: "By continuing, you agree to our\n",
            ),
            TextSpan(
              text: "Terms of Service",
              recognizer: TapGestureRecognizer()..onTap = onTermsTap,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const TextSpan(text: " • "),
            TextSpan(
              text: "Privacy Policy",
              recognizer: TapGestureRecognizer()..onTap = onPrivacyTap,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}