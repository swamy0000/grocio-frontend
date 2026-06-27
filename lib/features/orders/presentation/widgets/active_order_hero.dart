 import 'package:flutter/material.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class ActiveOrderHero extends StatelessWidget {
  const ActiveOrderHero({
    super.key,
    required this.title,
    required this.eta,
    required this.progress,
    required this.storeName,
    required this.onTrack,
    this.status = "Preparing your order",
    this.lastUpdated = "Updated just now",
  });

  final String title;
  final String eta;
  final double progress;
  final String storeName;
  final String status;
  final String lastUpdated;
  final VoidCallback onTrack;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.lg,
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        gradient: const LinearGradient(
          colors: [
            Color(0xff121212),
            Color(0xff1F1F1F),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.15),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          //-------------------------------------------------
          // TOP
          //-------------------------------------------------

          Row(
            children: [

              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.08),
                  borderRadius:
                      BorderRadius.circular(AppRadius.lg),
                ),
                child: const Icon(
                  Icons.delivery_dining,
                  color: Colors.white,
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
                      title,
                      style: AppTextStyles.title2.copyWith(
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [

                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.greenAccent,
                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 6),

                        Text(
                          status,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //-------------------------------------------------
          // ETA
          //-------------------------------------------------

          Text(
            eta,
            style: AppTextStyles.headline1.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            "Estimated delivery",
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          //-------------------------------------------------
          // Progress
          //-------------------------------------------------

          ClipRRect(
            borderRadius:
                BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor:
                  Colors.white.withOpacity(.10),
              color: Colors.greenAccent,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [

              Text(
                "${(progress * 100).round()}%",
                style: AppTextStyles.labelLarge.copyWith(
                  color: Colors.greenAccent,
                ),
              ),

              const Spacer(),

              Text(
                "Packing",
                style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.white70,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          //-------------------------------------------------
          // Store
          //-------------------------------------------------

          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.05),
              borderRadius:
                  BorderRadius.circular(AppRadius.lg),
            ),
            child: Row(
              children: [

                const Icon(
                  Icons.storefront_outlined,
                  color: Colors.white70,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      Text(
                        storeName,
                        style: AppTextStyles.labelLarge.copyWith(
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Text(
                        lastUpdated,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.white54,
                        ),
                      ),
                    ],
                  ),
                ),

                FilledButton.icon(
                  onPressed: onTrack,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.navigation),
                  label: const Text("Track"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}