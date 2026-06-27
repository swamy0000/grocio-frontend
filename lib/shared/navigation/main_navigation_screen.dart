import 'package:flutter/material.dart';
import 'package:grocio/features/cart/presentation/providers/cart_provider.dart';
import 'package:grocio/features/orders/presentation/screens/orders_screen.dart';
import 'package:provider/provider.dart';

import '../../features/cart_dock/presentation/overlay/cart_dock_overlay.dart';
import '../../features/categories/presentation/screens/categories_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import 'app_bottom_navigation.dart';
import 'navigation_provider.dart';
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartProvider>().loadCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    final navigation = context.watch<NavigationProvider>();

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          IndexedStack(
            index: navigation.currentIndex,
            children: const [
              HomeScreen(),
              CategoriesScreen(),
              OrdersScreen(),
              ProfileScreen(),
            ],
          ),
          Visibility(
            child: const CartDockOverlay(),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigation(),
    );
  }
}