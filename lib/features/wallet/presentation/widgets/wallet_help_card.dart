import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

class WalletHelpCard extends StatelessWidget {
  const WalletHelpCard({super.key, this.onSupport, this.onFaq, this.onTerms});

  final VoidCallback? onSupport;
  final VoidCallback? onFaq;
  final VoidCallback? onTerms;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.support_agent_rounded, color: AppColors.primary),
              const SizedBox(width: AppSpacing.sm),
              Text("Need Help?", style: AppTextStyles.title2),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            "We're here to help with wallet payments, refunds and transactions.",
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          _HelpTile(
            icon: Icons.chat_bubble_outline,
            title: "Contact Support",
            subtitle: "Chat with our support team",
            onTap: onSupport,
          ),

          const Divider(),

          _HelpTile(
            icon: Icons.help_outline,
            title: "FAQs",
            subtitle: "Common wallet questions",
            onTap: onFaq,
          ),

          const Divider(),

          _HelpTile(
            icon: Icons.description_outlined,
            title: "Terms & Conditions",
            subtitle: "Wallet usage policy",
            onTap: onTerms,
          ),
        ],
      ),
    );
  }
}

class _HelpTile extends StatelessWidget {
  const _HelpTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: .08),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),

            const SizedBox(width: AppSpacing.md),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.title3),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
