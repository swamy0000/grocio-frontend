import 'package:flutter/material.dart';

import '../../../../../shared/widgets/common/profile_tile.dart';

class LogoutTile extends StatelessWidget {

  const LogoutTile({
    super.key,
    required this.onLogout,
  });

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {

    return ProfileTile(

      title: "Logout",

      icon: Icons.logout,

      isDestructive: true,

      showChevron: false,

      onTap: onLogout,

    );

  }

}