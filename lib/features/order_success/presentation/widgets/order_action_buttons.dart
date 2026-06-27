import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class OrderActionButtons extends StatelessWidget {
  const OrderActionButtons({
    super.key,
    required this.onTrackOrder,
    required this.onContinueShopping,
  });

  final VoidCallback onTrackOrder;
  final VoidCallback onContinueShopping;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.stretch,
      children: [
        //------------------------------------------------------
        // Track Order
        //------------------------------------------------------

        SizedBox(
          height: 56,
          child: ElevatedButton.icon(
            onPressed: onTrackOrder,
            icon: const Icon(
              Icons.local_shipping_outlined,
              size: 20,
            ),
            label: Text(
              "Track Order",
              style: AppTextStyles.button.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppRadius.lg,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(
          height: AppSpacing.md,
        ),

        //------------------------------------------------------
        // Continue Shopping
        //------------------------------------------------------

        SizedBox(
          height: 56,
          child: OutlinedButton.icon(
            onPressed: onContinueShopping,
            icon: const Icon(
              Icons.shopping_bag_outlined,
              size: 20,
            ),
            label: Text(
              "Continue Shopping",
              style: AppTextStyles.button.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              side: BorderSide(
                color: AppColors.divider,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppRadius.lg,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}