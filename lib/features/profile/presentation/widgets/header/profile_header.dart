import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_radius.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/theme/app_text_styles.dart';

import '../../../data/models/profile_model.dart';

import 'profile_avatar.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.greeting,
    required this.profile,
    required this.onEdit,
  });

  final String greeting;
  final ProfileModel profile;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //----------------------------------------------------------
        // Greeting
        //----------------------------------------------------------

        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "$greeting 👋",
            style: AppTextStyles.headline3,
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        //----------------------------------------------------------
        // Avatar
        //----------------------------------------------------------

        ProfileAvatar(
          imageUrl: profile.profileImageUrl,
          name: profile.name,
        ),

        const SizedBox(height: AppSpacing.lg),

        //----------------------------------------------------------
        // Name
        //----------------------------------------------------------

        Text(
          profile.name,
          style: AppTextStyles.title1,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppSpacing.sm),

        //----------------------------------------------------------
        // Email
        //----------------------------------------------------------

        Text(
          profile.email,
          style: AppTextStyles.bodyMedium.copyWith(
            color: Colors.grey.shade700,
          ),
        ),

        const SizedBox(height: AppSpacing.xs),

        //----------------------------------------------------------
        // Phone
        //----------------------------------------------------------

        Text(
          profile.phoneNumber,
          style: AppTextStyles.bodyMedium.copyWith(
            color: Colors.grey.shade600,
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        //----------------------------------------------------------
        // Edit Button
        //----------------------------------------------------------

        OutlinedButton.icon(
          onPressed: onEdit,
          icon: const Icon(Icons.edit_outlined),
          label: const Text("Edit Profile"),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.black,
            side: const BorderSide(
              color: AppColors.softBorder,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppRadius.pill,
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }
}