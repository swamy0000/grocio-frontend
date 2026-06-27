import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

import '../providers/wallet_provider.dart';

class WalletQuickAddCard extends StatelessWidget {
  const WalletQuickAddCard({super.key});

  static const List<int> _amounts = [100, 200, 500, 1000, 2000, 5000];

  @override
  Widget build(BuildContext context) {
    return Consumer<WalletProvider>(
      builder: (_, provider, __) {
        return AppCard(
          radius: AppRadius.xl,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.flash_on_rounded, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Text("Quick Add Money", style: AppTextStyles.title3),
                ],
              ),

              const SizedBox(height: AppSpacing.sm),

              Text(
                "Choose an amount to instantly add to your wallet.",
                style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: _amounts
                    .map(
                      (amount) => _AmountChip(
                        amount: amount,
                        selected: provider.selectedQuickAmount == amount,
                        onTap: () {
                          provider.selectQuickAmount(amount);
                        },
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: AppSpacing.xl),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: provider.addMoney,
                  icon: const Icon(Icons.account_balance_wallet),
                  label: Text("Add ₹${provider.selectedQuickAmount}"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AmountChip extends StatelessWidget {
  const _AmountChip({
    required this.amount,
    required this.selected,
    required this.onTap,
  });

  final int amount;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 180),
      scale: selected ? 1.05 : 1,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: 96,
          height: 60,
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.softBorder,
            ),
            boxShadow: [
              BoxShadow(
                color: selected
                    ? AppColors.primary.withValues(alpha: .20)
                    : Colors.black12,
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: Text(
              "₹$amount",
              style: AppTextStyles.title3.copyWith(
                color: selected ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
