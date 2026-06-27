import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../data/models/order_status.dart';

class OrderProgress extends StatelessWidget {
  const OrderProgress({
    super.key,
    required this.status,
  });

  final String status;

  @override
  Widget build(BuildContext context) {
    final progress = status.progress;
    final color = status.color;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //----------------------------------------------------------
        // Status
        //----------------------------------------------------------

        Row(
          children: [
            Icon(
              status.icon,
              color: color,
              size: 18,
            ),

            const SizedBox(
              width: AppSpacing.xs,
            ),

            Expanded(
              child: Text(
                status.displayName,
                style: AppTextStyles.labelLarge.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            Text(
              "${(progress * 100).round()}%",
              style: AppTextStyles.caption.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),

        const SizedBox(
          height: AppSpacing.sm,
        ),

        //----------------------------------------------------------
        // Progress Bar
        //----------------------------------------------------------

        ClipRRect(
          borderRadius: BorderRadius.circular(
            AppRadius.pill,
          ),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: AppColors.softBorder,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),

        const SizedBox(
          height: AppSpacing.sm,
        ),

        //----------------------------------------------------------
        // Message
        //----------------------------------------------------------

        Text(
          _message,
          style: AppTextStyles.bodySmall.copyWith(
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  //----------------------------------------------------------
  // Status Message
  //----------------------------------------------------------

  String get _message {
    switch (status) {
      case OrderStatusValues.pendingPayment:
        return "Waiting for payment confirmation.";

      case OrderStatusValues.confirmed:
        return "Your order has been confirmed.";

      case OrderStatusValues.packed:
        return "Your order is packed and ready to dispatch.";

      case OrderStatusValues.outForDelivery:
        return "Delivery partner is on the way.";

      case OrderStatusValues.delivered:
        return "Your order has been delivered successfully.";

      case OrderStatusValues.cancelled:
        return "This order has been cancelled.";

      case OrderStatusValues.failed:
        return "Order processing failed.";

      default:
        return "";
    }
  }
}