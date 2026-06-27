import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/enums/view_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/buttons/premium_button.dart';
import '../../../../shared/widgets/common/app_card.dart';
import '../../../../shared/widgets/loading/app_shimmer.dart';
import '../../../../shared/widgets/network/app_network_image.dart';
import '../../../../shared/widgets/product/product_card.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../presentation/models/product_details_arguments.dart';
import '../../presentation/providers/product_details_provider.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.arguments});

  final ProductDetailsArguments arguments;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductDetailsProvider>().load(
        widget.arguments.productId.toString(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        title: const Text('Product Details'),
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: Consumer<ProductDetailsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && !provider.hasData) {
            return const _ProductDetailsLoadingView();
          }

          if (provider.state == ViewState.error && !provider.hasData) {
            return _ProductDetailsErrorView(
              message:
                  provider.errorMessage ?? 'Unable to load product details.',
              onRetry: () =>
                  provider.load(widget.arguments.productId.toString()),
            );
          }

          final details = provider.productDetails!;

          return RefreshIndicator(
            onRefresh: () =>
                provider.refresh(widget.arguments.productId.toString()),
            color: AppColors.black,
            backgroundColor: AppColors.white,
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                AppNetworkImage(
                  imageUrl: details.imageUrl,
                  height: 320,
                  radius: AppRadius.xxl,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        details.name,
                        style: AppTextStyles.headline2.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Icon(Icons.star, size: 18, color: AppColors.star),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            details.rating.toStringAsFixed(1),
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            '(${details.availableStock} in stock)',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        children: [
                          Text(
                            '₹${details.price.toStringAsFixed(0)}',
                            style: AppTextStyles.headline3.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          if (details.oldPrice > 0) ...[
                            const SizedBox(width: AppSpacing.sm),
                            Text(
                              '₹${details.oldPrice.toStringAsFixed(0)}',
                              style: AppTextStyles.bodySmall.copyWith(
                                decoration: TextDecoration.lineThrough,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        details.unit,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      PremiumButton(
                        text: details.isAvailable
                            ? 'Add to Cart'
                            : 'Out of Stock',
                        enabled: details.isAvailable,
                        onPressed: details.isAvailable
                            ? () async {
                                final product = details.toProductModel();
                                await context.read<CartProvider>().add(product);

                                if (context.mounted &&
                                    context.read<CartProvider>().errorMessage !=
                                        null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        context
                                            .read<CartProvider>()
                                            .errorMessage!,
                                      ),
                                    ),
                                  );
                                }
                              }
                            : null,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const Divider(color: AppColors.border),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Product details',
                        style: AppTextStyles.title3.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        details.description.isNotEmpty
                            ? details.description
                            : 'No description available.',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _DetailBadge(
                            label: 'Shelf life',
                            value: details.shelfLife.isNotEmpty
                                ? details.shelfLife
                                : 'N/A',
                          ),
                          _DetailBadge(
                            label: 'Origin',
                            value: details.countryOfOrigin.isNotEmpty
                                ? details.countryOfOrigin
                                : 'N/A',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (details.relatedProducts.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'You may also like',
                    style: AppTextStyles.title3.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    height: 300,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: details.relatedProducts.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: AppSpacing.md),
                      itemBuilder: (context, index) {
                        final related = details.relatedProducts[index];

                        return SizedBox(
                          width: 170,
                          child: ProductCard(
                            product: related.toProductModel(),
                            onTap: () {
                              context.push(
                                AppRoutes.productDetails,
                                extra: ProductDetailsArguments(
                                  productId: related.id,
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DetailBadge extends StatelessWidget {
  const _DetailBadge({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              value,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductDetailsLoadingView extends StatelessWidget {
  const _ProductDetailsLoadingView();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AppShimmer(
            width: double.infinity,
            height: 320,
            radius: AppRadius.xxl,
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppShimmer(
            width: double.infinity,
            height: 32,
            radius: AppRadius.xl,
          ),
          const SizedBox(height: AppSpacing.md),
          const AppShimmer(width: 120, height: 20, radius: AppRadius.sm),
          const SizedBox(height: AppSpacing.lg),
          const AppShimmer(
            width: double.infinity,
            height: 56,
            radius: AppRadius.xl,
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 3,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSpacing.md),
              itemBuilder: (_, __) {
                return const AppShimmer(
                  width: double.infinity,
                  height: 120,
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

class _ProductDetailsErrorView extends StatelessWidget {
  const _ProductDetailsErrorView({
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
