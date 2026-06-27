import 'package:flutter/material.dart';
import 'package:grocio/features/home/data/models/category_model.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_radius.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../shared/widgets/network/app_network_image.dart';

class CategoryCard extends StatefulWidget {
  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
    this.compact = false,
  });

  final CategoryModel category;
  final VoidCallback onTap;

  /// false -> Home
  /// true -> Categories
  final bool compact;

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final imageSize = widget.compact ? 72.0 : 84.0;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        scale: _pressed ? .97 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          decoration: BoxDecoration(
            color: AppColors.grey50,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: Colors.grey.shade100,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.02),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              onTap: widget.onTap,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: widget.compact ? 6 : 10,
                  vertical: widget.compact ? 8 : 10,
                ),
                child: Column(
                  children: [
                    const Spacer(),

                    Hero(
                      tag: "category_${widget.category.id}",
                      child: SizedBox(
                        width: imageSize,
                        height: imageSize,
                        child: AppNetworkImage(
                          imageUrl: widget.category.imageUrl,
                          fit: BoxFit.contain,
                          backgroundColor: Colors.transparent,
                        ),
                      ),
                    ),

                    SizedBox(height: widget.compact ? 8 : 10),

                    Text(
                      _displayName(widget.category.name),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall.copyWith(
                        fontSize: widget.compact ? 12 : 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        height: 1.2,
                      ),
                    ),

                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _displayName(String value) {
    switch (value.toLowerCase().trim()) {
      case "tea, coffee & health drinks":
        return "Tea & Coffee";

      case "cold drinks & juices":
        return "Cold Drinks";

      case "atta, rice & dal":
        return "Atta, Rice";

      case "masala, oil & more":
        return "Masala & Oil";

      case "vegetables & fruits":
        return "Vegetables\n& Fruits";

      case "dairy & breakfast":
        return "Dairy &\nBreakfast";

      case "instant & frozen food":
        return "Instant & Frozen\nFood";

      case "organic & healthy living":
        return "Organic & Healthy\nLiving";

      case "cleaning essentials":
        return "Cleaning\nEssentials";

      case "personal care":
        return "Personal\nCare";

      case "beauty & cosmetics":
        return "Beauty &\nCosmetics";

      case "chicken, meat & fish":
        return "Chicken, Meat &\nFish";

      case "pharmacy & wellness":
        return "Pharmacy &\nWellness";

      case "sauces & spreads":
        return "Sauces &\nSpreads";

      default:
        return value;
    }
  }
}