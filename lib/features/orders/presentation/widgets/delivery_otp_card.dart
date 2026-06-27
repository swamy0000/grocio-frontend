import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

class DeliveryOtpCard extends StatelessWidget {
  const DeliveryOtpCard({
    super.key,
    required this.otp,
  });

  final String otp;

  @override
  Widget build(BuildContext context) {
    if (otp.isEmpty) {
      return const SizedBox.shrink();
    }

    return AppCard(
      radius: AppRadius.xl,
      borderColor: Colors.orange.shade200,
      color: Colors.orange.shade50,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          //------------------------------------------------
          // Icon
          //------------------------------------------------

          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.lock_outline,
              color: Colors.orange.shade700,
              size: 34,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          Text(
            "Delivery Verification OTP",
            style: AppTextStyles.title3,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 4),

          Text(
            "Share this OTP only with the delivery partner after receiving your order.",
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.grey.shade700,
              height: 1.4,
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          //------------------------------------------------
          // OTP
          //------------------------------------------------

          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,
            children: otp
                .split("")
                .map(
                  (e) => _OtpDigit(
                    digit: e,
                  ),
                )
                .toList(),
          ),

          const SizedBox(height: AppSpacing.lg),

          Divider(
            color: Colors.orange.shade100,
          ),

          const SizedBox(height: AppSpacing.md),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              icon: const Icon(Icons.copy),
              label: const Text("Copy OTP"),
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(text: otp),
                );

                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        "OTP copied successfully",
                      ),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _OtpDigit extends StatelessWidget {
  const _OtpDigit({
    required this.digit,
  });

  final String digit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
          AppRadius.lg,
        ),
        border: Border.all(
          color: Colors.orange.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        digit,
        style:
            AppTextStyles.headline2.copyWith(
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    );
  }
}