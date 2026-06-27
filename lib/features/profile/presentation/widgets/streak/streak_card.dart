import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_radius.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/theme/app_text_styles.dart';

import '../../../../../shared/widgets/common/app_card.dart';

class StreakCard extends StatelessWidget {
  const StreakCard({
    super.key,
    required this.streak,
    this.onViewRewards,
  });

  final int streak;

  final VoidCallback? onViewRewards;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xxl,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //----------------------------------------------------------
          // Header
          //----------------------------------------------------------

          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(
                    AppRadius.lg,
                  ),
                ),
                child: Icon(
                  Icons.local_fire_department,
                  color: Colors.orange.shade700,
                  size: 28,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Shopping Streak",
                      style: AppTextStyles.title2,
                    ),

                    const SizedBox(height: 2),

                    Text(
                      "Shop daily and earn rewards",
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.xl),

          //----------------------------------------------------------
          // Streak Count
          //----------------------------------------------------------

          Row(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [
              Text(
                "$streak",
                style: AppTextStyles.headline1.copyWith(
                  color: Colors.orange.shade700,
                ),
              ),

              const SizedBox(width: AppSpacing.sm),

              Padding(
                padding: const EdgeInsets.only(
                  bottom: 6,
                ),
                child: Text(
                  streak == 1
                      ? "Day"
                      : "Days",
                  style: AppTextStyles.title3,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            streak == 0
                ? "Start shopping today and build your streak to unlock exciting rewards."
                : "Awesome! Keep shopping every day to maintain your streak.",
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.grey.shade700,
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          //----------------------------------------------------------
          // Progress
          //----------------------------------------------------------

          ClipRRect(
            borderRadius: BorderRadius.circular(
              AppRadius.pill,
            ),
            child: LinearProgressIndicator(
              value: (streak % 30) / 30,
              minHeight: 8,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation(
                Colors.orange.shade600,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          //----------------------------------------------------------
          // Footer
          //----------------------------------------------------------

          if (onViewRewards != null)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onViewRewards,
                icon: const Icon(
                  Icons.card_giftcard,
                ),
                label: const Text(
                  "View Rewards",
                ),
              ),
            ),
        ],
      ),
    );
  }
}