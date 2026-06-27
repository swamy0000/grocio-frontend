import 'package:grocio/core/location/repository/location_repository.dart';
import 'package:grocio/core/payment/razorpay_service.dart';
import 'package:grocio/features/address/data/repository/addresses_repository.dart';
import 'package:grocio/features/coupon/data/repository/coupon_repository.dart';
import 'package:grocio/features/orders/data/repository/orders_repository.dart';
import 'package:grocio/features/profile/data/repository/profile_repository.dart';
import 'package:grocio/features/wallet/data/repository/wallet_repository.dart';
import 'package:grocio/shared/location/services/location_permission_service.dart';
import 'package:grocio/shared/location/services/location_service.dart';
import 'package:grocio/shared/maps/map_engine.dart';
import 'package:grocio/shared/maps/providers/osm_map_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../features/auth/data/repository/auth_repository.dart';
import '../features/cart/data/repository/cart_repository.dart';
import '../features/categories/data/repository/categories_repository.dart';
import '../features/home/data/repository/home_repository.dart';
import '../features/products/data/repository/products_repository.dart';

class AppRepositories {
  AppRepositories._();

  static List<SingleChildWidget> get providers => [
    Provider<AuthRepository>(create: (_) => AuthRepository()),

    Provider<CategoriesRepository>(create: (_) => CategoriesRepository()),

    Provider<HomeRepository>(create: (_) => HomeRepository()),

    Provider<CartRepository>(create: (_) => CartRepository()),

    Provider<ProductsRepository>(create: (_) => ProductsRepository()),

    Provider<ProfileRepository>(create: (_) => ProfileRepository()),

    Provider<OrdersRepository>(create: (_) => OrdersRepository()),

    Provider<WalletRepository>(create: (_) => WalletRepository()),

    Provider<RazorpayService>(
      create: (_) => RazorpayService(),
      dispose: (_, service) => service.dispose(),
    ),

    Provider(create: (_) => const LocationPermissionService()),

    Provider(create: (_) => const LocationService()),
    Provider<MapEngine>(create: (_) => MapEngine(provider: OsmMapProvider())),

    Provider<AddressesRepository>(create: (_) => AddressesRepository()),

    Provider<LocationRepository>(create: (_) => LocationRepository()),
    Provider<CouponRepository>(create: (_) => CouponRepository()),
  ];
}
