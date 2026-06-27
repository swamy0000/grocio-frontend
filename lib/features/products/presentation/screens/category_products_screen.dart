import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/core/widgets/buttons/premium_button.dart';
import 'package:grocio/features/products/presentation/widgets/sticky_chip_delegate.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/enums/view_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/loading/app_shimmer.dart';
import '../../../../shared/widgets/product/product_card.dart';
import '../../data/models/subcategory_model.dart';
import '../models/category_products_arguments.dart';
import '../models/product_details_arguments.dart';
import '../providers/category_products_provider.dart';

class CategoryProductsScreen extends StatefulWidget {
  const CategoryProductsScreen({super.key, required this.arguments});

  final CategoryProductsArguments arguments;

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoryProductsProvider>().load(
        widget.arguments.categoryId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        title: Text(widget.arguments.categoryName),
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: Consumer<CategoryProductsProvider>(
        builder: (context, provider, child) {
          final state = provider.state;

          if (provider.isLoading && !provider.hasData) {
            return const _CategoryProductsLoadingView();
          }

          if (state.state == ViewState.error && !provider.hasData) {
            return _CategoryProductsErrorView(
              message: state.errorMessage ?? 'Unable to load products.',
              onRetry: () => provider.load(widget.arguments.categoryId),
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.refresh(widget.arguments.categoryId),
            color: AppColors.black,
            backgroundColor: AppColors.white,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: StickyChipDelegate(
                    height: 56,
                    child: _SubcategoryChips(
                      subcategories: state.subcategories,
                      selectedSubcategoryId: state.selectedSubcategoryId,
                      onTap: (subcategoryId) {
                        provider.selectSubcategory(
                          subcategoryId,
                          widget.arguments.categoryId,
                        );
                      },
                    ),
                  ),
                ),
                state.products.isEmpty
                    ? SliverFillRemaining(
                        hasScrollBody: false,
                        child: _CategoryProductsEmptyView(
                          onRefresh: () =>
                              provider.refresh(widget.arguments.categoryId),
                        ),
                      )
                    : SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.sm,
                        ),
                        sliver: SliverGrid(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                mainAxisExtent: 275,
                              ),
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            final product = state.products[index];
                            return ProductCard(
                              compact: true,
                              product: product.toProductModel(),
                              onTap: () {
                                context.push(
                                  AppRoutes.productDetails,
                                  extra: ProductDetailsArguments(
                                    productId: product.id,
                                  ),
                                );
                              },
                            );
                          }, childCount: state.products.length),
                        ),
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SubcategoryChips extends StatelessWidget {
  const _SubcategoryChips({
    required this.subcategories,
    required this.selectedSubcategoryId,
    required this.onTap,
  });

  final List<SubcategoryModel> subcategories;
  final int? selectedSubcategoryId;
  final void Function(int? subcategoryId) onTap;

  @override
  Widget build(BuildContext context) {
    final items = [
      const _SubcategoryChipData(id: null, name: 'All'),
      ...subcategories.map(
        (subcategory) =>
            _SubcategoryChipData(id: subcategory.id, name: subcategory.name),
      ),
    ];

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final selected = selectedSubcategoryId == item.id;

          return InkWell(
            borderRadius: BorderRadius.circular(AppRadius.xxl),
            onTap: () => onTap(item.id),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? AppColors.black : AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.xxl),
                border: Border.all(
                  color: selected ? AppColors.black : Colors.grey.shade200,
                ),
              ),
              child: Center(
                child: Text(
                  item.name,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: selected ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SubcategoryChipData {
  const _SubcategoryChipData({required this.id, required this.name});

  final int? id;
  final String name;
}

class _CategoryProductsLoadingView extends StatelessWidget {
  const _CategoryProductsLoadingView();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        0,
      ),
      child: Column(
        children: [
          const AppShimmer(
            width: double.infinity,
            height: 36,
            radius: AppRadius.xxl,
          ),

          const SizedBox(height: 16),

          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 6,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                mainAxisExtent: 275,
              ),
              itemBuilder: (_, __) {
                return const AppShimmer(
                  width: double.infinity,
                  height: double.infinity,
                  radius: AppRadius.xl,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryProductsErrorView extends StatelessWidget {
  const _CategoryProductsErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            PremiumButton(text: 'Retry', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}

class _CategoryProductsEmptyView extends StatelessWidget {
  const _CategoryProductsEmptyView({super.key, required this.onRefresh});

  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'No products found.',
            style: AppTextStyles.title3.copyWith(color: AppColors.textPrimary),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Try another category or refresh the list.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          PremiumButton(text: 'Refresh', onPressed: onRefresh),
        ],
      ),
    );
  }
}
