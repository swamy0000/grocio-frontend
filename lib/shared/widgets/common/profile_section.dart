import 'package:flutter/material.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
    this.padding,
  });

  final String title;

  final Widget child;

  final Widget? trailing;

  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.only(top: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //----------------------------------------------------------
          // Section Header
          //----------------------------------------------------------
          Row(
            children: [
              Expanded(child: Text(title, style: AppTextStyles.title2)),

              if (trailing != null) trailing!,
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          //----------------------------------------------------------
          // Section Content
          //----------------------------------------------------------
          child,
        ],
      ),
    );
  }
}
