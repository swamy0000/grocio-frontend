import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

class DeliveryEtaCountdown extends StatelessWidget {
  const DeliveryEtaCountdown({
    super.key,
    required this.remainingMinutes,
    this.arrivalWindow = "Estimated arrival",
  });

  final int remainingMinutes;
  final String arrivalWindow;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xxl,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.08),
              borderRadius: BorderRadius.circular(AppRadius.xl),
            ),
            child: Center(
              child: Text(
                "$remainingMinutes",
                style: AppTextStyles.headline2.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.lg),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$remainingMinutes mins remaining",
                  style: AppTextStyles.title2,
                ),

                const SizedBox(height: 4),

                Text(
                  arrivalWindow,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                ClipRRect(
                  borderRadius:
                      BorderRadius.circular(AppRadius.pill),
                  child: const LinearProgressIndicator(
                    value: .72,
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}