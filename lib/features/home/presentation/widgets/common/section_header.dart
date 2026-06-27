import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/theme/app_text_styles.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showSeeAll = true,
    this.onSeeAll,
  });

  final String title;
  final String? subtitle;
  final bool showSeeAll;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.center,
        children: [

          //-----------------------------------------
          // Title
          //-----------------------------------------

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style:
                      AppTextStyles.title2.copyWith(
                    fontWeight:
                        FontWeight.w800,
                    letterSpacing: -.4,
                  ),
                ),

                if ((subtitle ?? "")
                    .trim()
                    .isNotEmpty) ...[
                  const SizedBox(height: 4),

                  Text(
                    subtitle!,
                    style: AppTextStyles.bodySmall
                        .copyWith(
                      color:
                          AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),

          //-----------------------------------------
          // View All
          //-----------------------------------------

          if (showSeeAll)
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius:
                    BorderRadius.circular(30),
                onTap: onSeeAll,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [

                      Text(
                        "View All",
                        style: AppTextStyles
                            .bodyMedium
                            .copyWith(
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),

                      const SizedBox(width: 4),

                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 13,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}