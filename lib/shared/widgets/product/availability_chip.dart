import 'package:flutter/material.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_text_styles.dart';

class AvailabilityChip extends StatelessWidget {
  const AvailabilityChip({
    super.key,
    required this.available,
  });

  final bool available;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: available
            ? Colors.green.shade50
            : Colors.red.shade50,
        borderRadius:
            BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        available
            ? "In Stock"
            : "Out of Stock",
        style: AppTextStyles.caption.copyWith(
          color: available
              ? Colors.green
              : Colors.red,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}