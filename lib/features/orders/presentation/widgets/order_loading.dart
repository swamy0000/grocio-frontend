import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';

class OrderLoading extends StatelessWidget {
  const OrderLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      children: const [

        // Hero Loading
        _HeroSkeleton(),

        SizedBox(height: AppSpacing.lg),

        // Orders
        _OrderLoadingCard(),

        SizedBox(height: AppSpacing.md),

        _OrderLoadingCard(),

        SizedBox(height: AppSpacing.md),

        _OrderLoadingCard(),
      ],
    );
  }
}

class _HeroSkeleton extends StatelessWidget {
  const _HeroSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(AppRadius.xxl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              _box(48, 48),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    _line(140),

                    const SizedBox(height: 10),

                    _line(90),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          _line(110, height: 34),

          const SizedBox(height: 20),

          _line(double.infinity, height: 8),

          const SizedBox(height: 24),

          _line(double.infinity, height: 52),
        ],
      ),
    );
  }
}

class _OrderLoadingCard extends StatelessWidget {
  const _OrderLoadingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(AppRadius.xxl),
        border: Border.all(
          color: AppColors.softBorder,
        ),
      ),
      child: Column(
        children: [

          //----------------------------------------
          // Header
          //----------------------------------------

          Row(
            children: [

              _line(110, height: 28),

              const Spacer(),

              _line(60),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          //----------------------------------------
          // Product
          //----------------------------------------

          Row(
            children: [

              _box(60, 60),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    _line(170),

                    const SizedBox(height: 10),

                    _line(120),

                    const SizedBox(height: 10),

                    _line(80),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          //----------------------------------------
          // Progress
          //----------------------------------------

          _line(double.infinity, height: 6),

          const SizedBox(height: 8),

          Row(
            children: [

              _line(70),

              const Spacer(),

              _line(40),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          //----------------------------------------
          // Buttons
          //----------------------------------------

          Row(
            children: [

              Expanded(
                child: _box(
                  double.infinity,
                  46,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: _box(
                  double.infinity,
                  46,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _line(
  double width, {
  double height = 14,
}) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius:
          BorderRadius.circular(AppRadius.md),
    ),
  );
}

Widget _box(
  double width,
  double height,
) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius:
          BorderRadius.circular(AppRadius.lg),
    ),
  );
}