import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/features/address/data/models/address_model.dart';
import 'package:grocio/features/address/presentation/providers/addresses_provider.dart';
import 'package:grocio/features/cart/presentation/widgets/coupon_card.dart';
import 'package:grocio/features/checkout/data/models/payment_arguments.dart';
import 'package:grocio/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:grocio/shared/navigation/app_bottom_navigation.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';

import '../../../../core/theme/app_spacing.dart';

import '../providers/cart_provider.dart';

import '../widgets/cart_item_card.dart';
import '../widgets/cart_summary_card.dart';
import '../widgets/checkout_bar.dart';
import '../widgets/delivery_info_card.dart';
import '../widgets/empty_cart_view.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final cart = context.read<CartProvider>();

      await cart.loadCart();

      if (!mounted) {
        return;
      }

      await context.read<AddressesProvider>().loadAddresses();

      await context.read<CouponProvider>().loadActiveCoupon(
        cartTotal: cart.totalAmount,
      );
    });
  }

  Future<void> _checkout() async {
    final cartProvider = context.read<CartProvider>();

    final addressProvider = context.read<AddressesProvider>();

    //--------------------------------------------------
    // Address Validation
    //--------------------------------------------------

    final AddressModel? selected = addressProvider.selectedAddress;

    if (selected == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please add a delivery address.")),
      );

      return;
    }

    //--------------------------------------------------
    // Cart Validation
    //--------------------------------------------------

    final canProceed = await cartProvider.validateCart();

    if (!mounted) return;

    if (!canProceed) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            cartProvider.validation?.message ??
                cartProvider.errorMessage ??
                "Unable to continue.",
          ),
        ),
      );

      return;
    }

    //--------------------------------------------------
    // Payment
    //--------------------------------------------------

    context.push(
      AppRoutes.payment,
      extra: PaymentArguments(
        addressId: selected.addressId,
        payableAmount: cartProvider.totalAmount,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CartProvider>();

    final couponProvider = context.watch<CouponProvider>();

    //------------------------------------------------------
    // Loading
    //------------------------------------------------------

    if (provider.isLoading && provider.items.isEmpty) {
      return const Scaffold(
        body: SafeArea(child: Center(child: CircularProgressIndicator())),
      );
    }

    //------------------------------------------------------
    // Empty
    //------------------------------------------------------

    if (!provider.isLoading && provider.items.isEmpty) {
      return const Scaffold(body: SafeArea(child: EmptyCartView()));
    }

    //------------------------------------------------------
    // Screen
    //------------------------------------------------------

    return Scaffold(
      appBar: AppBar(title: const Text("Shopping Cart"), centerTitle: false),

      // bottomNavigationBar: CheckoutBar(
      //   total: provider.totalAmount,
      //   itemCount: provider.itemCount,
      //   isLoading: provider.isLoading,
      //   onCheckout: _checkout,
      // ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CheckoutBar(
            total: provider.totalAmount,
            itemCount: provider.itemCount,
            isLoading: provider.isLoading,
            onCheckout: _checkout,
          ),
          const AppBottomNavigation(),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: provider.loadCart,

          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              //----------------------------------
              // Delivery
              //----------------------------------
              const DeliveryInfoCard(),

              const SizedBox(height: AppSpacing.lg),

              //----------------------------------
              // Items
              //----------------------------------
              ...provider.items.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: CartItemCard(item: item),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              //----------------------------------
              // Coupon
              //----------------------------------
              CouponCard(
                title: couponProvider.appliedCoupon == null
                    ? "Apply Coupon"
                    : couponProvider.appliedCoupon!.couponCode,

                subtitle: couponProvider.appliedCoupon == null
                    ? "Save more on this order"
                    : "Saved on this order",

                discount: couponProvider.appliedCoupon == null
                    ? null
                    : "Saved ${couponProvider.appliedCoupon!.formattedDiscount}",

                isApplied: couponProvider.appliedCoupon != null,

                onChange: () async {
                  final changed = await context.push<bool>(AppRoutes.coupons);

                  if (!mounted) {
                    return;
                  }

                  if (changed == true) {
                    await context.read<CouponProvider>().loadActiveCoupon(
                      cartTotal: provider.totalAmount,
                    );
                  }
                },

                onRemove: couponProvider.appliedCoupon == null
                    ? null
                    : () async {
                        await context.read<CouponProvider>().removeCoupon();

                        if (!mounted) {
                          return;
                        }

                        setState(() {});
                      },
              ),

              const SizedBox(height: AppSpacing.lg),

              //----------------------------------
              // Summary
              //----------------------------------
              CartSummaryCard(
                subtotal: provider.totalAmount,

                productDiscount: 0, // Backend later

                discount: couponProvider.appliedCoupon?.discountAmount ?? 0,

                deliveryCharge: 0,

                platformFee: 0, // Backend later

                tax: 0,
              ),
              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}
