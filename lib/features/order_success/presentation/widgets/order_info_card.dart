import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class OrderInfoCard extends StatelessWidget {
  const OrderInfoCard({
    super.key,
    required this.orderNumber,
    required this.amount,
    required this.paymentMethod,
    this.estimatedTime = "25 - 30 mins",
  });

  final String orderNumber;
  final double amount;
  final String paymentMethod;
  final String estimatedTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
          AppRadius.lg,
        ),
        border: Border.all(
          color: AppColors.divider,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _infoTile(
            title: "Order Number",
            value: orderNumber,
            icon: Icons.receipt_long_outlined,
          ),

          _divider(),

          _infoTile(
            title: "Estimated Delivery",
            value: estimatedTime,
            icon: Icons.access_time_rounded,
          ),

          _divider(),

          _paymentTile(),
        ],
      ),
    );
  }

  //----------------------------------------------------------
  // Payment
  //----------------------------------------------------------

  Widget _paymentTile() {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius:
                BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.payments_outlined,
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                "Payment",
                style: AppTextStyles.bodySmall
                    .copyWith(
                  color:
                      AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                "₹${amount.toStringAsFixed(0)}",
                style: AppTextStyles.title2.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                _paymentName(),
                style: AppTextStyles.bodySmall
                    .copyWith(
                  color:
                      AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  //----------------------------------------------------------
  // Common Tile
  //----------------------------------------------------------

  Widget _infoTile({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius:
                BorderRadius.circular(12),
          ),
          child: Icon(icon),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.bodySmall
                    .copyWith(
                  color:
                      AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                style: AppTextStyles.title3.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  //----------------------------------------------------------
  // Divider
  //----------------------------------------------------------

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.lg,
      ),
      child: Divider(
        color: AppColors.divider,
        height: 1,
      ),
    );
  }

  //----------------------------------------------------------
  // Payment Name
  //----------------------------------------------------------

  String _paymentName() {
    switch (paymentMethod.toUpperCase()) {
      case "COD":
        return "Cash on Delivery";

      case "RAZORPAY":
        return "Paid via Razorpay";

      case "PHONEPE":
        return "Paid via PhonePe";

      case "GOOGLE_PAY":
        return "Paid via Google Pay";

      case "WALLET":
        return "Paid using Wallet";

      default:
        return paymentMethod;
    }
  }
}