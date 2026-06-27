import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

class ProfileTile extends StatelessWidget {
  const ProfileTile({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.subtitle,
    this.trailing,
    this.iconColor,
    this.showChevron = true,
    this.isDestructive = false,
  });

  final String title;
  final String? subtitle;

  final IconData icon;

  final VoidCallback onTap;

  final Widget? trailing;

  final Color? iconColor;

  final bool showChevron;

  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final Color color = isDestructive
        ? Colors.red
        : (iconColor ?? Colors.black87);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(color: AppColors.softBorder),
          ),
          child: Row(
            children: [
              //----------------------------------------------------
              // Icon
              //----------------------------------------------------
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .08),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(icon, color: color, size: 22),
              ),

              const SizedBox(width: AppSpacing.md),

              //----------------------------------------------------
              // Text
              //----------------------------------------------------
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.title3.copyWith(
                        color: isDestructive ? Colors.red : Colors.black,
                      ),
                    ),

                    if (subtitle != null) ...[
                      const SizedBox(height: 3),

                      Text(
                        subtitle!,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              //----------------------------------------------------
              // Trailing
              //----------------------------------------------------
              if (trailing != null) trailing!,

              if (showChevron)
                const Padding(
                  padding: EdgeInsets.only(left: AppSpacing.sm),
                  child: Icon(
                    Icons.chevron_right,
                    size: 22,
                    color: Colors.grey,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
