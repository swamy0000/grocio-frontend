import 'package:flutter/material.dart';
import 'package:grocio/shared/widgets/animations/staggered_fade_slide.dart';

import '../../../../../core/theme/app_spacing.dart';
import '../../../../../shared/widgets/product/product_card.dart';

import '../../../data/models/section_model.dart';

import '../common/section_header.dart';

class ProductSection extends StatelessWidget {
  const ProductSection({super.key, required this.section});

  final SectionModel section;

  @override
  Widget build(BuildContext context) {
    if (section.products.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: section.title,
            subtitle: section.subtitle,
            showSeeAll: true,
            onSeeAll: () {},
          ),

          const SizedBox(height: AppSpacing.lg),

          _buildLayout(context),
        ],
      ),
    );
  }

  Widget _buildLayout(BuildContext context) {
    switch (section.layoutType.toUpperCase()) {
      case 'GRID':
        return _buildGrid(context);

      case 'LIST':
        return _buildList(context);

      case 'CAROUSEL':
      case 'HORIZONTAL':
      default:
        return _buildHorizontal(context);
    }
  }

  //==================================================
  // Horizontal
  //==================================================

  Widget _buildHorizontal(BuildContext context) {
    return SizedBox(
      height: 272,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: section.products.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (_, index) {
          return SizedBox(
            width: 178,
            child: StaggeredFadeSlide(
              index: index,
              child: ProductCard(product: section.products[index]),
            ),
          );
        },
      ),
    );
  }

  //==================================================
  // Grid
  //==================================================

  Widget _buildGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: section.products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.63,
      ),
      itemBuilder: (_, index) {
        return StaggeredFadeSlide(
          index: index,
          child: ProductCard(product: section.products[index]),
        );
      },
    );
  }

  //==================================================
  // List
  //==================================================

  Widget _buildList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(left: 2, right: 2),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: section.products.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (_, index) {
        return StaggeredFadeSlide(
          index: index,
          child: SizedBox(
            height: 120,
            child: Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        section.products[index].name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
