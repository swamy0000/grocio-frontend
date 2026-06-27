import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_radius.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../shared/widgets/buttons/icon_circle_button.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({
    super.key,
    required this.deliveryTime,
    required this.addressTitle,
    required this.addressSubtitle,
    required this.userName,
    this.notificationCount = 0,
    this.profileImage,
    this.onAddressTap,
    this.onNotificationTap,
    this.onProfileTap,
  });

  final String deliveryTime;

  /// Example : Home
  final String addressTitle;

  /// Example : Madhapur, Hyderabad
  final String addressSubtitle;

  final String userName;

  final String? profileImage;

  final int notificationCount;

  final VoidCallback? onAddressTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          //------------------------------------------------
          // Left
          //------------------------------------------------

          Expanded(
            child: InkWell(
              onTap: onAddressTap,
              borderRadius: BorderRadius.circular(
                AppRadius.lg,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    "⚡ Delivery in $deliveryTime",
                    style:
                        AppTextStyles.bodySmall.copyWith(
                      color: Colors.green.shade700,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      Flexible(
                        child: Text(
                          addressTitle,
                          overflow:
                              TextOverflow.ellipsis,
                          style: AppTextStyles.title2
                              .copyWith(
                            fontWeight:
                                FontWeight.w800,
                          ),
                        ),
                      ),

                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 20,
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  Text(
                    addressSubtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        AppTextStyles.bodySmall.copyWith(
                      color:
                          AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          //------------------------------------------------
          // Notification
          //------------------------------------------------

          Stack(
            children: [

              IconCircleButton(
                icon: Icons.notifications_none_rounded,
                onPressed: onNotificationTap,
              ),

              if (notificationCount > 0)
                Positioned(
                  right: 2,
                  top: 2,
                  child: Container(
                    constraints:
                        const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 4,
                    ),
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      notificationCount > 99
                          ? "99+"
                          : "$notificationCount",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(width: 14),

          //------------------------------------------------
          // Profile
          //------------------------------------------------

          InkWell(
            onTap: onProfileTap,
            borderRadius:
                BorderRadius.circular(100),
            child: CircleAvatar(
              radius: 22,
              backgroundColor: Colors.black,
              backgroundImage: profileImage != null
                  ? NetworkImage(profileImage!)
                  : null,
              child: profileImage == null
                  ? Text(
                      userName.isEmpty
                          ? "G"
                          : userName[0]
                              .toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}