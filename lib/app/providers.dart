import 'package:grocio/core/location/providers/map_provider.dart';
import 'package:grocio/core/location/repository/location_repository.dart';
import 'package:grocio/core/payment/razorpay_service.dart';
import 'package:grocio/features/address/data/repository/addresses_repository.dart';
import 'package:grocio/features/address/presentation/providers/addresses_provider.dart';
import 'package:grocio/features/auth/data/repository/auth_repository.dart';
import 'package:grocio/features/cart/data/repository/cart_repository.dart';
import 'package:grocio/features/cart_dock/presentation/providers/cart_dock_provider.dart';
import 'package:grocio/features/categories/data/repository/categories_repository.dart';
import 'package:grocio/features/checkout/presentation/providers/checkout_provider.dart';
import 'package:grocio/features/coupon/data/repository/coupon_repository.dart';
import 'package:grocio/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:grocio/features/home/data/repository/home_repository.dart';
import 'package:grocio/features/orders/data/repository/orders_repository.dart';
import 'package:grocio/features/orders/presentation/providers/orders_provider.dart';
import 'package:grocio/features/products/data/repository/products_repository.dart';
import 'package:grocio/features/profile/data/repository/profile_repository.dart';
import 'package:grocio/features/profile/presentation/providers/profile_provider.dart';
import 'package:grocio/features/wallet/data/repository/wallet_repository.dart';
import 'package:grocio/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:grocio/shared/location/providers/location_provider.dart';
import 'package:grocio/shared/location/services/location_permission_service.dart';
import 'package:grocio/shared/location/services/location_service.dart';
import 'package:grocio/shared/navigation/navigation_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../features/auth/presentation/providers/auth_provider.dart';
import '../features/cart/presentation/providers/cart_provider.dart';
import '../features/categories/presentation/providers/categories_provider.dart';
import '../features/home/presentation/providers/home_provider.dart';
import '../features/products/presentation/providers/category_products_provider.dart';
import '../features/products/presentation/providers/product_details_provider.dart';

class AppProviders {
  AppProviders._();

  static List<SingleChildWidget> get providers => [
    ChangeNotifierProvider(create: (_) => NavigationProvider()),

    ChangeNotifierProvider<AuthProvider>(
      create: (context) =>
          AuthProvider(repository: context.read<AuthRepository>()),
    ),

    ChangeNotifierProvider<HomeProvider>(
      create: (context) => HomeProvider(
        repository: context.read<HomeRepository>(),
        authRepository: context.read<AuthRepository>(),
        addressRepository: context.read<AddressesRepository>(),
      ),
    ),

    ChangeNotifierProvider<CategoriesProvider>(
      create: (context) =>
          CategoriesProvider(repository: context.read<CategoriesRepository>()),
    ),

    ChangeNotifierProvider<CategoryProductsProvider>(
      create: (context) => CategoryProductsProvider(
        repository: context.read<ProductsRepository>(),
      ),
    ),

    ChangeNotifierProvider<ProductDetailsProvider>(
      create: (context) => ProductDetailsProvider(
        repository: context.read<ProductsRepository>(),
      ),
    ),

    ChangeNotifierProvider<CartProvider>(
      create: (context) => CartProvider(
        repository: context.read<CartRepository>(),
        authRepository: context.read<AuthRepository>(),
      ),
    ),

    ChangeNotifierProvider<CheckoutProvider>(
      create: (context) => CheckoutProvider(
        repository: context.read<CartRepository>(),
        authRepository: context.read<AuthRepository>(),
        razorpayService: context.read<RazorpayService>(),
      ),
    ),

    ChangeNotifierProvider<OrdersProvider>(
      create: (context) => OrdersProvider(
        repository: context.read<OrdersRepository>(),
        authRepository: context.read<AuthRepository>(),
      ),
    ),

    ChangeNotifierProvider<WalletProvider>(
      create: (context) =>
          WalletProvider(repository: context.read<WalletRepository>()),
    ),

    ChangeNotifierProvider(
      create: (context) => ProfileProvider(
        repository: context.read<ProfileRepository>(),
        authRepository: context.read<AuthRepository>(),
      ),
    ),

    ChangeNotifierProvider(
      create: (context) => LocationProvider(
        locationService: context.read<LocationService>(),
        permissionService: context.read<LocationPermissionService>(),
      ),
    ),

    ChangeNotifierProvider(
      create: (context) => AddressesProvider(
        repository: context.read<AddressesRepository>(),
        authRepository: context.read<AuthRepository>(),
      ),
    ),

    ChangeNotifierProvider(
      create: (context) =>
          MapProvider(repository: context.read<LocationRepository>()),
    ),
    ChangeNotifierProvider(
      create: (context) => CouponProvider(
        repository: context.read<CouponRepository>(),
        authRepository: context.read<AuthRepository>(),
      ),
    ),

    ChangeNotifierProvider(create: (_) => CartDockProvider()),
  ];
}
