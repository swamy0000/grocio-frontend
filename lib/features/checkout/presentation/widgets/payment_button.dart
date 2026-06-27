import 'package:flutter/material.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class PaymentButton extends StatelessWidget {
  const PaymentButton({
    super.key,
    required this.amount,
    required this.loading,
    required this.onPressed,
  });

  final double amount;
  final bool loading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: SizedBox(
          height: 68,
          child: ElevatedButton(
            onPressed: loading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  AppRadius.lg,
                ),
              ),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(
                milliseconds: 250,
              ),
              child: loading
                  ? const _LoadingView()
                  : _ButtonContent(
                      amount: amount,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.amount,
  });

  final double amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      key: const ValueKey("pay"),
      children: [
        const Icon(
          Icons.lock_outline_rounded,
          size: 22,
          color: Colors.white,
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                "Pay ₹${amount.toStringAsFixed(0)}",
                style: AppTextStyles.button.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                "Secure payment",
                style:
                    AppTextStyles.caption.copyWith(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),

        const Icon(
          Icons.arrow_forward_ios_rounded,
          color: Colors.white,
          size: 18,
        ),
      ],
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return Row(
      key: const ValueKey("loading"),
      mainAxisAlignment:
          MainAxisAlignment.center,
      children: [
        const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.4,
            color: Colors.white,
          ),
        ),

        const SizedBox(width: 16),

        Text(
          "Processing Payment...",
          style: AppTextStyles.button.copyWith(
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}