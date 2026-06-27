import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../providers/wallet_provider.dart';

class WalletAddMoneySheet extends StatefulWidget {
  const WalletAddMoneySheet({super.key});

  @override
  State<WalletAddMoneySheet> createState() => _WalletAddMoneySheetState();
}

class _WalletAddMoneySheetState extends State<WalletAddMoneySheet> {
  static const List<int> amounts = [100, 200, 500, 1000, 2000, 5000];

  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();

    final provider = context.read<WalletProvider>();

    _controller = TextEditingController(
      text: provider.selectedQuickAmount.toString(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WalletProvider>(
      builder: (_, provider, __) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: .72,
          minChildSize: .60,
          maxChildSize: .92,
          builder: (_, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //----------------------------------
                    Center(
                      child: Container(
                        width: 46,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    Text("Add Money", style: AppTextStyles.headline3),

                    const SizedBox(height: 4),

                    Text(
                      "Choose an amount to add to your wallet.",
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    Text("Quick Amount", style: AppTextStyles.title3),

                    const SizedBox(height: AppSpacing.md),

                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: amounts.map((amount) {
                        final selected = provider.selectedQuickAmount == amount;

                        return _AmountChip(
                          amount: amount,
                          selected: selected,
                          onTap: () {
                            provider.selectQuickAmount(amount);

                            _controller.text = amount.toString();
                          },
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    Row(
                      children: [
                        Expanded(child: Divider(color: Colors.grey.shade300)),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text("OR"),
                        ),
                        Expanded(child: Divider(color: Colors.grey.shade300)),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    Text("Custom Amount", style: AppTextStyles.title3),

                    const SizedBox(height: AppSpacing.md),

                    TextField(
                      controller: _controller,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        prefixText: "₹ ",
                        hintText: "Enter amount",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                        ),
                      ),
                      onChanged: (value) {
                        final amount = int.tryParse(value);

                        if (amount == null) {
                          return;
                        }

                        provider.selectQuickAmount(amount);
                      },
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: .06),
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.account_balance_wallet,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "You'll Pay",
                              style: AppTextStyles.bodyMedium,
                            ),
                          ),
                          Text(
                            "₹${provider.selectedQuickAmount}",
                            style: AppTextStyles.headline3.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton(
                        onPressed: provider.selectedQuickAmount <= 0
                            ? null
                            : () async {
                                final success = await provider.addMoney();

                                if (!context.mounted) {
                                  return;
                                }

                                if (success) {
                                  Navigator.pop(context);
                                }
                              },
                        child: Text("Continue", style: AppTextStyles.button),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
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
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      child: Material(
        color: selected ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: onTap,
          child: Container(
            width: 95,
            height: 54,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: selected ? AppColors.primary : AppColors.softBorder,
              ),
            ),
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
