import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

class EmptyOrders extends StatelessWidget {
  const EmptyOrders({
    super.key,
    this.message,
  });

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          children: [
            //-------------------------------------------------
            // Illustration
            //-------------------------------------------------

            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 70,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            //-------------------------------------------------
            // Title
            //-------------------------------------------------

            Text(
              "Your Kitchen Awaits 🛒",
              style: AppTextStyles.headline3,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppSpacing.md),

            Text(
              message ??
                  "Fresh groceries, daily essentials and quick deliveries are just one tap away.",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: Colors.grey.shade600,
                height: 1.6,
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            //-------------------------------------------------
            // Benefits
            //-------------------------------------------------

            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: const [
                _BenefitChip(
                  icon: Icons.flash_on,
                  label: "10 min delivery",
                ),
                _BenefitChip(
                  icon: Icons.local_offer_outlined,
                  label: "Daily deals",
                ),
                _BenefitChip(
                  icon: Icons.verified_outlined,
                  label: "Fresh guarantee",
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xxl),

            //-------------------------------------------------
            // Primary CTA
            //-------------------------------------------------

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  context.go(AppRoutes.main);
                },
                icon: const Icon(Icons.shopping_cart_outlined),
                label: const Text("Start Shopping"),
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            //-------------------------------------------------
            // Secondary CTA
            //-------------------------------------------------

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  context.go(AppRoutes.main);
                },
                icon: const Icon(Icons.local_fire_department_outlined),
                label: const Text("Browse Today's Deals"),
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),

            //-------------------------------------------------
            // Tip Card
            //-------------------------------------------------

            AppCard(
              radius: AppRadius.xl,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lightbulb_outline,
                      color: Colors.amber,
                    ),

                    const SizedBox(width: AppSpacing.md),

                    Expanded(
                      child: Text(
                        "Tip: Reorder your weekly essentials in one tap once you've placed your first order.",
                        style: AppTextStyles.bodySmall.copyWith(
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BenefitChip extends StatelessWidget {
  const _BenefitChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        icon,
        size: 18,
        color: AppColors.primary,
      ),
      label: Text(label),
      backgroundColor: AppColors.primary.withOpacity(.06),
      side: BorderSide.none,
      visualDensity: VisualDensity.compact,
    );
  }
}