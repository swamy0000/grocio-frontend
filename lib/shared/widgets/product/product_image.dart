import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_tokens.dart';

import '../network/app_network_image.dart';
import 'product_badge.dart';
import 'rating_badge.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.imageUrl,
    this.rating = 0,
    this.badge,
    this.deliveryLabel,
    this.compact = false,
  });

  final String? imageUrl;
  final double rating;
  final String? badge;
  final String? deliveryLabel;

  /// Category screen = true
  /// Home screen = false
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: compact
          ? ProductTokens.imageHeight + 18
          : ProductTokens.imageHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.productSurface,
        borderRadius: BorderRadius.circular(
          ProductTokens.imageRadius,
        ),
      ),
      child: Stack(
        children: [
          //--------------------------------------------------
          // Product Image
          //--------------------------------------------------

          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.all(
                compact
                    ? ProductTokens.imagePadding - 2
                    : ProductTokens.imagePadding,
              ),
              child: Hero(
                tag: imageUrl ?? "",
                child: AppNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.contain,
                  backgroundColor: Colors.transparent,
                ),
              ),
            ),
          ),

          //--------------------------------------------------
          // Product Badge
          //--------------------------------------------------

          if ((badge ?? "").isNotEmpty)
            Positioned(
              left: compact ? 8 : 10,
              top: compact ? 8 : 10,
              child: Transform.scale(
                scale: compact ? .90 : 1,
                alignment: Alignment.topLeft,
                child: ProductBadge(
                  text: badge!,
                ),
              ),
            ),

          //--------------------------------------------------
          // Delivery Label
          //--------------------------------------------------

          if ((deliveryLabel ?? "").isNotEmpty)
            Positioned(
              right: compact ? 8 : 10,
              top: compact ? 8 : 10,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? 8 : 10,
                  vertical: compact ? 4 : 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(
                    AppRadius.pill,
                  ),
                ),
                child: Text(
                  deliveryLabel!,
                  style: TextStyle(
                    fontSize: compact ? 10 : 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.green,
                  ),
                ),
              ),
            ),

          //--------------------------------------------------
          // Rating
          //--------------------------------------------------

          if (!compact && rating > 0)
            Positioned(
              right: 10,
              bottom: 10,
              child: RatingBadge(
                rating: rating,
              ),
            ),
        ],
      ),
    );
  }
}