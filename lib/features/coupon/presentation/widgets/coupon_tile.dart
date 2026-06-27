import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../data/models/coupon_model.dart';

class CouponTile extends StatelessWidget {
  const CouponTile({
    super.key,
    required this.coupon,
    required this.onApply,
    this.isLoading = false,
  });

  final CouponModel coupon;

  final VoidCallback onApply;

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final canApply = coupon.applicable;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.softBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //--------------------------------------------------
            // Header
            //--------------------------------------------------
            Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3E0),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.local_offer_rounded,
                    color: Color(0xFFEF6C00),
                    size: 30,
                  ),
                ),
                const Spacer(),

                Text(
                  coupon.displayDiscount,
                  style: AppTextStyles.title3.copyWith(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            //--------------------------------------------------
            // Title
            //--------------------------------------------------
            Text(coupon.title, style: AppTextStyles.title3),

            const SizedBox(height: 4),

            Text(coupon.description, style: AppTextStyles.bodyMedium),

            //--------------------------------------------------
            // Unlock reason
            //--------------------------------------------------
            if (!canApply && coupon.reason != null) ...[
              const SizedBox(height: AppSpacing.md),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(.08),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: Colors.orange,
                      size: 18,
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        coupon.reason!,
                        style: AppTextStyles.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: AppSpacing.lg),

            //--------------------------------------------------
            // Button
            //--------------------------------------------------
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: canApply && !isLoading ? onApply : null,
                child: isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(canApply ? "Apply Coupon" : "Not Eligible"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
