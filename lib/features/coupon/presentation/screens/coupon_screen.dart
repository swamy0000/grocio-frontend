import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_spacing.dart';

import '../../../cart/presentation/providers/cart_provider.dart';

import '../providers/coupon_provider.dart';

import '../widgets/coupon_card.dart';
import '../widgets/coupon_input.dart';
import '../widgets/coupon_tile.dart';

class CouponScreen extends StatefulWidget {
  const CouponScreen({super.key});

  @override
  State<CouponScreen> createState() => _CouponScreenState();
}

class _CouponScreenState extends State<CouponScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final cart = context.read<CartProvider>();

      final provider = context.read<CouponProvider>();

      await provider.loadActiveCoupon();

      await provider.loadBestCoupon(cartTotal: cart.totalAmount);

      await provider.loadCoupons(cartTotal: cart.totalAmount);
    });
  }

  //----------------------------------------------------------
  // Apply Coupon
  //----------------------------------------------------------

  Future<void> _applyCoupon(String code) async {
    final cart = context.read<CartProvider>();

    final provider = context.read<CouponProvider>();

    final success = await provider.validateCoupon(
      code: code,
      cartTotal: cart.totalAmount,
    );

    if (!mounted || !success) {
      return;
    }

    await provider.saveCoupon();

    if (!mounted) {
      return;
    }

    Navigator.pop(context, true);
  }
  //----------------------------------------------------------
  // Remove Coupon
  //----------------------------------------------------------

  Future<void> _removeCoupon() async {
    final provider = context.read<CouponProvider>();

    await provider.removeCoupon();

    if (!mounted) {
      return;
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CouponProvider>(
      builder: (_, provider, __) {
        return Scaffold(
          appBar: AppBar(title: const Text("Coupons")),

          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                //----------------------------------------------------------
                // Applied Coupon
                //----------------------------------------------------------
                if (provider.appliedCoupon != null)
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.local_offer_rounded, color: Colors.green),

                            const SizedBox(width: 10),

                            Expanded(
                              child: Text(
                                provider.appliedCoupon!.couponCode,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),

                            FilledButton.tonal(
                              onPressed: _removeCoupon,
                              child: const Text("Remove"),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Saved ${provider.appliedCoupon!.formattedDiscount}",
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                if (provider.appliedCoupon != null)
                  const SizedBox(height: AppSpacing.lg),

                //----------------------------------------------------------
                // Best Coupon
                //----------------------------------------------------------
                if (provider.bestCoupon != null &&
                    provider.appliedCoupon == null)
                  CouponCard(
                    title: "Best Coupon",
                    subtitle: provider.bestCoupon!.couponCode,
                    discount: "Save ${provider.bestCoupon!.formattedDiscount}",
                    onTap: () => _applyCoupon(provider.bestCoupon!.couponCode),
                  ),

                if (provider.bestCoupon != null &&
                    provider.appliedCoupon == null)
                  const SizedBox(height: AppSpacing.lg),

                //----------------------------------------------------------
                // Manual Entry
                //----------------------------------------------------------
                CouponInput(
                  isLoading: provider.isValidating,
                  errorText: provider.error,
                  onApply: _applyCoupon,
                ),

                const SizedBox(height: AppSpacing.xl),

                //----------------------------------------------------------
                // Available Coupons
                //----------------------------------------------------------
                Text(
                  provider.appliedCoupon == null
                      ? "Available Coupons"
                      : "Other Available Coupons",
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: AppSpacing.md),

                if (provider.isLoading)
                  const Center(child: CircularProgressIndicator()),

                if (!provider.isLoading && provider.coupons.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: Text("No coupons available")),
                  ),

                if (!provider.isLoading)
                  ...provider.coupons.map(
                    (coupon) => CouponTile(
                      coupon: coupon,
                      isLoading: provider.isValidating,
                      onApply: () => _applyCoupon(coupon.code),
                    ),
                  ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        );
      },
    );
  }
}
