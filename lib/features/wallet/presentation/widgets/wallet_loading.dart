import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';

class WalletLoading extends StatelessWidget {
  const WalletLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          const _Skeleton(
            height: 240,
            radius: AppRadius.xxl,
          ),

          const SizedBox(height: AppSpacing.lg),

          const _Skeleton(
            height: 190,
            radius: AppRadius.xl,
          ),

          const SizedBox(height: AppSpacing.lg),

          ...List.generate(
            4,
            (_) => const Padding(
              padding: EdgeInsets.only(
                bottom: AppSpacing.md,
              ),
              child: _Skeleton(
                height: 88,
                radius: AppRadius.xl,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton({
    required this.height,
    this.radius = AppRadius.lg,
  });

  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(
          radius,
        ),
        border: Border.all(
          color: AppColors.softBorder,
        ),
      ),
    );
  }
}