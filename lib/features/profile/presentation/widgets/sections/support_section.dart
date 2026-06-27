import 'package:flutter/material.dart';

import '../../../../../shared/widgets/common/profile_tile.dart';

class SupportSection extends StatelessWidget {
  const SupportSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //----------------------------------------------------------
        // Help Center
        //----------------------------------------------------------

        ProfileTile(
          title: "Help Center",
          subtitle: "FAQs & Support",
          icon: Icons.help_outline_rounded,
          onTap: () {
            // TODO
          },
        ),

        //----------------------------------------------------------
        // Contact Us
        //----------------------------------------------------------

        ProfileTile(
          title: "Contact Us",
          subtitle: "We're here to help",
          icon: Icons.support_agent_outlined,
          onTap: () {
            // TODO
          },
        ),

        //----------------------------------------------------------
        // Rate App
        //----------------------------------------------------------

        ProfileTile(
          title: "Rate Grocio",
          subtitle: "Share your experience",
          icon: Icons.star_outline_rounded,
          onTap: () {
            // TODO
          },
        ),

        //----------------------------------------------------------
        // Privacy Policy
        //----------------------------------------------------------

        ProfileTile(
          title: "Privacy Policy",
          subtitle: "Read our privacy policy",
          icon: Icons.privacy_tip_outlined,
          onTap: () {
            // TODO
          },
        ),

        //----------------------------------------------------------
        // About
        //----------------------------------------------------------

        ProfileTile(
          title: "About Grocio",
          subtitle: "Version, licenses & more",
          icon: Icons.info_outline_rounded,
          onTap: () {
            // TODO
          },
        ),
      ],
    );
  }
}