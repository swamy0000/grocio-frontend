import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/cart/presentation/providers/cart_provider.dart';

import '../../../core/theme/app_duration.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_tokens.dart';

import '../../models/product_model.dart';

import '../buttons/add_to_cart_button.dart';
import '../buttons/quantity_button.dart';
import '../common/app_card.dart';
import 'price_widget.dart';
import 'product_image.dart';
import 'product_name.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.compact = false,
  });

  final ProductModel product;
  final VoidCallback? onTap;
  final bool compact;

  Future<void> _addToCart(
    BuildContext context,
    CartProvider cart,
  ) async {
    await cart.add(product);

    if (!context.mounted) return;

    if (cart.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(cart.errorMessage!)),
      );
    }
  }

  Future<void> _increase(
    BuildContext context,
    CartProvider cart,
  ) async {
    await cart.increase(product);

    if (!context.mounted) return;

    if (cart.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(cart.errorMessage!)),
      );
    }
  }

  Future<void> _decrease(
    BuildContext context,
    CartProvider cart,
  ) async {
    await cart.decrease(product);

    if (!context.mounted) return;

    if (cart.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(cart.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final qty = cart.quantity(product);

    return AppCard(
      onTap: onTap,
      padding: EdgeInsets.all(compact ? 12 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //--------------------------------------------------
          // Product Image
          //--------------------------------------------------

          ProductImage(
            compact: compact,
            imageUrl: product.imageUrl,
            badge: product.badge,
            rating: product.rating,
          ),

          SizedBox(height: compact ? 8 : 14),

          //--------------------------------------------------
          // Product Name
          //--------------------------------------------------

          ProductName(
            compact: compact,
            brand: product.brand,
            name: product.name,
            unit: product.unit,
          ),

          const Spacer(),

          //--------------------------------------------------
          // Price + Cart
          //--------------------------------------------------

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: PriceWidget(
                  compact: compact,
                  price: product.price,
                  oldPrice: product.oldPrice,
                ),
              ),

              SizedBox(width: compact ? 6 : 8),

              SizedBox(
                width: compact
                    ? ProductTokens.buttonWidth - 6
                    : ProductTokens.buttonWidth,
                child: AnimatedSwitcher(
                  duration: AppDuration.fast,
                  switchInCurve: AppMotion.standard,
                  switchOutCurve: AppMotion.standard,
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: qty == 0
                      ? AddToCartButton(
                          key: const ValueKey('add'),
                          enabled: product.isAvailable,
                          onPressed: () => _addToCart(context, cart),
                        )
                      : QuantityButton(
                          key: const ValueKey('qty'),
                          quantity: qty,
                          onAdd: () => _increase(context, cart),
                          onRemove: () => _decrease(context, cart),
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}