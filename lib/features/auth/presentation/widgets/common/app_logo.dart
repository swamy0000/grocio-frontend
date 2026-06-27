import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.logoSize = 120,
    this.showTagline = true,
  });

  final double logoSize;
  final bool showTagline;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Hero(
          tag: 'crazymart_logo',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              'assets/images/app_icon.png',
              width: logoSize,
              height: logoSize,
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 18),

        Text(
          "𝒞𝓇𝒶𝓏𝓎𝑀𝒶𝓇𝓉",
          style: AppTextStyles.headline2.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        if (showTagline) ...[
          const SizedBox(height: 8),
          Text(
            "Fast Grocery Delivery",
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ],
    );
  }
}