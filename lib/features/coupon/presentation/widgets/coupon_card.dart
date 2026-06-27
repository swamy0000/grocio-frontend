import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class CouponCard extends StatelessWidget {
  const CouponCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.discount,
    this.isApplied = false,
  });

  final String title;
  final String subtitle;
  final String? discount;
  final bool isApplied;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.softBorder),
          ),
          child: Row(
            children: [
              //------------------------------------------------
              // Coupon Icon
              //------------------------------------------------
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.local_offer_rounded,
                  color: Color(0xFFEF6C00),
                  size: 28,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              //------------------------------------------------
              // Text
              //------------------------------------------------
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.title3),

                    const SizedBox(height: 4),

                    Text(subtitle, style: AppTextStyles.bodySmall),

                    if (discount != null) ...[
                      const SizedBox(height: 6),

                      Text(
                        discount!,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              //------------------------------------------------
              // Right
              //------------------------------------------------
              if (isApplied)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text("Applied"),
                )
              else
                const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
