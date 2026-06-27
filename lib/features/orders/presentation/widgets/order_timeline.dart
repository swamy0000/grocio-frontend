import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../data/models/order_status.dart';

class OrderTimeline extends StatelessWidget {
  const OrderTimeline({super.key, required this.status, this.updatedAt});

  final String status;
  final DateTime? updatedAt;

  static const List<_TimelineStep> _steps = [
    _TimelineStep(
      status: OrderStatusValues.confirmed,
      title: "Order Confirmed",
      subtitle: "We've received your order",
      icon: Icons.check_circle,
    ),
    _TimelineStep(
      status: OrderStatusValues.packed,
      title: "Packed",
      subtitle: "Items packed and ready",
      icon: Icons.inventory_2_outlined,
    ),
    _TimelineStep(
      status: OrderStatusValues.outForDelivery,
      title: "Out For Delivery",
      subtitle: "Delivery partner is on the way",
      icon: Icons.local_shipping_outlined,
    ),
    _TimelineStep(
      status: OrderStatusValues.delivered,
      title: "Delivered",
      subtitle: "Order delivered successfully",
      icon: Icons.home_filled,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex = _steps.indexWhere((e) => e.status == status);

    return Column(
      children: List.generate(_steps.length, (index) {
        final step = _steps[index];

        final completed = currentIndex >= index;

        final current = currentIndex == index;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //--------------------------------------
              // Indicator
              //--------------------------------------
              Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: completed ? AppColors.primary : Colors.white,
                      border: Border.all(
                        color: completed
                            ? AppColors.primary
                            : Colors.grey.shade300,
                        width: 2,
                      ),
                      boxShadow: current
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: .20),
                                blurRadius: 12,
                                spreadRadius: 2,
                              ),
                            ]
                          : null,
                    ),
                    child: Icon(
                      completed ? Icons.check : step.icon,
                      color: completed ? Colors.white : Colors.grey,
                      size: 18,
                    ),
                  ),

                  if (index != _steps.length - 1)
                    Expanded(
                      child: Container(
                        width: 3,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        decoration: BoxDecoration(
                          color: completed
                              ? AppColors.primary
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(width: AppSpacing.md),

              //--------------------------------------
              // Text
              //--------------------------------------
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 6, bottom: AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: AppTextStyles.title3.copyWith(
                          color: completed ? Colors.black : Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        step.subtitle,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),

                      if (current && updatedAt != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          "Updated ${_formatDate(updatedAt!)}",
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  String _formatDate(DateTime date) {
    final hour = date.hour > 12
        ? date.hour - 12
        : date.hour == 0
        ? 12
        : date.hour;

    final minute = date.minute.toString().padLeft(2, '0');

    final period = date.hour >= 12 ? "PM" : "AM";

    return "$hour:$minute $period";
  }
}

class _TimelineStep {
  final String status;
  final String title;
  final String subtitle;
  final IconData icon;

  const _TimelineStep({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}
