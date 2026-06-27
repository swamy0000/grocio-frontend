import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

class OrderRiderCard extends StatelessWidget {
  const OrderRiderCard({
    super.key,
    this.name = "Rahul Kumar",
    this.rating = "4.9",
    this.totalDeliveries = "1,862 deliveries",
    this.vehicle = "Electric Scooter",
    this.phone = "+91 ••••••5421",
    this.imageUrl,
    this.onCall,
    this.onChat,
    this.onTrack,
  });

  final String name;
  final String rating;
  final String totalDeliveries;
  final String vehicle;
  final String phone;

  final String? imageUrl;

  final VoidCallback? onCall;
  final VoidCallback? onChat;
  final VoidCallback? onTrack;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xxl,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          //-----------------------------------------
          // Header
          //-----------------------------------------

          Row(
            children: [

              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.grey.shade200,
                backgroundImage:
                    imageUrl != null
                        ? NetworkImage(imageUrl!)
                        : null,
                child: imageUrl == null
                    ? const Icon(
                        Icons.person,
                        size: 30,
                      )
                    : null,
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      name,
                      style: AppTextStyles.title2,
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [

                        const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 16,
                        ),

                        const SizedBox(width: 4),

                        Text(
                          rating,
                          style:
                              AppTextStyles.bodyMedium,
                        ),

                        const SizedBox(width: 10),

                        Flexible(
                          child: Text(
                            totalDeliveries,
                            overflow:
                                TextOverflow.ellipsis,
                            style:
                                AppTextStyles.bodySmall
                                    .copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          //-----------------------------------------
          // Vehicle
          //-----------------------------------------

          Container(
            padding: const EdgeInsets.all(
              AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius:
                  BorderRadius.circular(
                AppRadius.lg,
              ),
            ),
            child: Row(
              children: [

                const Icon(
                  Icons.electric_scooter,
                  color: AppColors.primary,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      Text(
                        vehicle,
                        style:
                            AppTextStyles.labelLarge,
                      ),

                      Text(
                        phone,
                        style:
                            AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          //-----------------------------------------
          // Buttons
          //-----------------------------------------

          Row(
            children: [

              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onCall,
                  icon: const Icon(
                    Icons.call_outlined,
                  ),
                  label: const Text("Call"),
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onChat,
                  icon: const Icon(
                    Icons.chat_bubble_outline,
                  ),
                  label: const Text("Chat"),
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: FilledButton.icon(
                  onPressed: onTrack,
                  icon: const Icon(
                    Icons.location_searching,
                  ),
                  label: const Text("Track"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}