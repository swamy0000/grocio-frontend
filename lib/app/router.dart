import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/app/app_routes.dart';
import 'package:grocio/features/address/presentation/models/address_form_arguments.dart';
import 'package:grocio/features/address/presentation/screens/add_edit_address_screen.dart';
import 'package:grocio/features/address/presentation/screens/addresses_screen.dart';
import 'package:grocio/features/address/presentation/screens/location_search_screen.dart';
import 'package:grocio/features/address/presentation/screens/map_picker_screen.dart';
import 'package:grocio/features/auth/presentation/screens/forgot_pin_screen.dart';
import 'package:grocio/features/auth/presentation/screens/login_screen.dart';
import 'package:grocio/features/auth/presentation/screens/phone_screen.dart';
import 'package:grocio/features/auth/presentation/screens/register_screen.dart';
import 'package:grocio/features/auth/presentation/screens/splash_screen.dart';
import 'package:grocio/features/cart/presentation/screens/cart_screen.dart';
import 'package:grocio/features/checkout/data/models/payment_arguments.dart';
import 'package:grocio/features/checkout/presentation/screens/payment_screen.dart';
import 'package:grocio/features/coupon/presentation/screens/coupon_screen.dart';
import 'package:grocio/features/home/presentation/screens/home_screen.dart';
import 'package:grocio/features/order_success/presentation/models/order_success_arguments.dart';
import 'package:grocio/features/order_success/presentation/screens/order_success_screen.dart';
import 'package:grocio/features/orders/presentation/screens/order_details_screen.dart';
import 'package:grocio/features/orders/presentation/screens/orders_screen.dart';
import 'package:grocio/features/products/presentation/models/category_products_arguments.dart';
import 'package:grocio/features/products/presentation/models/product_details_arguments.dart';
import 'package:grocio/features/products/presentation/screens/category_products_screen.dart';
import 'package:grocio/features/products/presentation/screens/product_details_screen.dart';
import 'package:grocio/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:grocio/features/profile/presentation/screens/profile_screen.dart';
import 'package:grocio/features/wallet/presentation/screens/wallet_screen.dart';
import 'package:grocio/shared/navigation/main_navigation_screen.dart';
import 'package:grocio/shared/widgets/cart/cart_dock_wrapper.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: AppRoutes.phone,
        builder: (context, state) => const PhoneScreen(),
      ),
      GoRoute(
        path: AppRoutes.main,
        builder: (_, __) => const MainNavigationScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),

      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          final phone = state.extra as String;

          return LoginScreen(phoneNumber: phone);
        },
      ),

      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) {
          final phone = state.extra as String;

          return RegisterScreen(phoneNumber: phone);
        },
      ),

      GoRoute(
        path: AppRoutes.forgotPin,
        builder: (context, state) {
          final phone = state.extra as String;

          return ForgotPinScreen(phoneNumber: phone);
        },
      ),

      GoRoute(
        path: AppRoutes.payment,
        builder: (context, state) {
          final args = state.extra as PaymentArguments;

          return PaymentScreen(arguments: args);
        },
      ),

      GoRoute(
        path: AppRoutes.orderSuccess,
        builder: (context, state) {
          final args = state.extra as OrderSuccessArguments;

          return OrderSuccessScreen(arguments: args);
        },
      ),
      GoRoute(
        path: AppRoutes.categoryProducts,
        builder: (context, state) {
          final args = state.extra as CategoryProductsArguments;
          return CartDockWrapper(
            child: CategoryProductsScreen(arguments: args),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.productDetails,
        builder: (context, state) {
          final args = state.extra as ProductDetailsArguments;
          return CartDockWrapper(child: ProductDetailsScreen(arguments: args));
        },
      ),

      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) {
          return const ProfileScreen();
        },
      ),

      GoRoute(
        path: AppRoutes.editProfile,
        builder: (context, state) {
          return const CartDockWrapper(child: EditProfileScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.orders,
        builder: (_, __) => const CartDockWrapper(child: OrdersScreen()),
      ),

      GoRoute(
        path: AppRoutes.orderDetails,
        builder: (_, state) {
          final orderId = state.extra as int;

          return CartDockWrapper(child: OrderDetailsScreen(orderId: orderId));
        },
      ),

      GoRoute(
        path: AppRoutes.wallet,
        builder: (_, __) => const CartDockWrapper(child: WalletScreen()),
      ),

      GoRoute(
        path: AppRoutes.addresses,
        builder: (context, state) {
          final args =
              state.extra as AddressFormArguments? ??
              const AddressFormArguments();

          return CartDockWrapper(child: AddressesScreen(arguments: args));
        },
      ),

      GoRoute(
        path: AppRoutes.addAddress,
        builder: (context, state) {
          final args =
              state.extra as AddressFormArguments? ??
              const AddressFormArguments();

          return CartDockWrapper(child: AddEditAddressScreen(arguments: args));
        },
      ),

      GoRoute(
        path: AppRoutes.editAddress,
        builder: (context, state) {
          final args = state.extra as AddressFormArguments;

          return CartDockWrapper(child: AddEditAddressScreen(arguments: args));
        },
      ),

      GoRoute(
        path: AppRoutes.mapPicker,
        builder: (_, __) => const MapPickerScreen(),
      ),

      GoRoute(
        path: AppRoutes.locationSearch,
        builder: (_, __) => const LocationSearchScreen(),
      ),

      GoRoute(
        path: AppRoutes.coupons,
        builder: (context, state) => const CouponScreen(),
      ),
      GoRoute(
        path: AppRoutes.cart,
        builder: (context, state) => const CartScreen(),
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(child: Text('Route not found: ${state.uri}')),
      );
    },
  );
}
