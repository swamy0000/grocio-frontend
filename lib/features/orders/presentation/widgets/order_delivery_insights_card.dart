import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

class OrderDeliveryInsightsCard extends StatelessWidget {
  const OrderDeliveryInsightsCard({
    super.key,
    this.packingTime = "Packed in 2 mins",
    this.route = "Fastest delivery route selected",
    this.packingNote = "Frozen items packed last",
    this.substitution = "No substitutions made",
  });

  final String packingTime;
  final String route;
  final String packingNote;
  final String substitution;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xxl,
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
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(.08),
                  borderRadius:
                      BorderRadius.circular(AppRadius.lg),
                ),
                child: Icon(
                  Icons.auto_awesome,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Delivery Insights",
                      style: AppTextStyles.title3,
                    ),

                    const SizedBox(height: 2),

                    Text(
                      "Live updates from your order",
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          _InsightTile(
            icon: Icons.flash_on_rounded,
            title: packingTime,
          ),

          const SizedBox(height: AppSpacing.md),

          _InsightTile(
            icon: Icons.route_outlined,
            title: route,
          ),

          const SizedBox(height: AppSpacing.md),

          _InsightTile(
            icon: Icons.ac_unit,
            title: packingNote,
          ),

          const SizedBox(height: AppSpacing.md),

          _InsightTile(
            icon: Icons.check_circle_outline,
            title: substitution,
          ),
        ],
      ),
    );
  }
}

class _InsightTile extends StatelessWidget {
  const _InsightTile({
    required this.icon,
    required this.title,
  });

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 18,
            color: AppColors.primary,
          ),
        ),

        const SizedBox(width: AppSpacing.md),

        Expanded(
          child: Text(
            title,
            style: AppTextStyles.bodyMedium,
          ),
        ),
      ],
    );
  }
}