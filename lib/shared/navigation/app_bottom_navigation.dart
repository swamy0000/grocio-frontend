import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'navigation_provider.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final navigation = context.watch<NavigationProvider>();
    return BottomNavigationBar(
      currentIndex: navigation.currentIndex,
      onTap: navigation.changeTab,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 10,

      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey.shade600,

      selectedFontSize: 12,
      unselectedFontSize: 12,

      selectedLabelStyle: AppTextStyles.bodySmall.copyWith(
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: AppTextStyles.bodySmall,

      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined, size: 24),
          activeIcon: Icon(Icons.home, size: 28),
          label: "Home",
        ),

        const BottomNavigationBarItem(
          icon: Icon(Icons.grid_view_outlined, size: 24),
          activeIcon: Icon(Icons.grid_view, size: 28),
          label: "Categories",
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_outlined, size: 24),
          activeIcon: Icon(Icons.shopping_bag_outlined, size: 28),
          label: "Orders",
        ),

        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline, size: 24),
          activeIcon: Icon(Icons.person, size: 28),
          label: "Profile",
        ),
      ],
    );
  }
}
