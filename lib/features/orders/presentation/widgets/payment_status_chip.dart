import 'package:flutter/material.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class PaymentStatusChip extends StatelessWidget {
  const PaymentStatusChip({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final s = status.toUpperCase();

    Color color;

    IconData icon;

    switch (s) {
      case "COMPLETED":
        color = Colors.green;
        icon = Icons.check_circle;
        break;

      case "UNPAID":
        color = Colors.orange;
        icon = Icons.pending;
        break;

      case "FAILED":
        color = Colors.red;
        icon = Icons.error;
        break;

      default:
        color = Colors.grey;
        icon = Icons.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(s, style: AppTextStyles.labelLarge.copyWith(color: color)),
        ],
      ),
    );
  }
}
