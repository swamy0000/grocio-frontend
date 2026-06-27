import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/app/app_routes.dart';
import 'package:grocio/core/widgets/buttons/premium_button.dart';
import 'package:grocio/features/home/presentation/widgets/search/home_search_bar.dart';
import 'package:grocio/features/home/presentation/widgets/search/sticky_search_delegate.dart';
import 'package:grocio/features/products/presentation/models/category_products_arguments.dart';
import 'package:provider/provider.dart';

import '../../../../core/enums/view_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/loading/app_shimmer.dart';
import '../providers/categories_provider.dart';
import '../widgets/category/categories_header.dart';
import '../widgets/category/category_card.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoriesProvider>().loadCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey50,
      body: SafeArea(
        child: Consumer<CategoriesProvider>(
          builder: (context, provider, child) {
            final state = provider.state;

            if (provider.isLoading && !provider.hasData) {
              return const _CategoriesLoadingView();
            }

            if (state.state == ViewState.error && !provider.hasData) {
              return _CategoriesErrorView(
                message: state.errorMessage ?? 'Unable to load categories.',
                onRetry: provider.loadCategories,
              );
            }

            return RefreshIndicator(
              onRefresh: provider.refresh,
              color: AppColors.black,
              backgroundColor: AppColors.white,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  // Header
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      AppSpacing.md,
                      AppSpacing.md,
                      4,
                    ),
                    sliver: const SliverToBoxAdapter(child: CategoriesHeader()),
                  ),

                  // Sticky Search
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: StickySearchDelegate(
                      child: HomeSearchBar(
                        onTap: () {
                          // TODO: Navigate to Search Screen
                        },
                        onVoiceTap: () {
                          // TODO: Voice Search
                        },
                      ),
                    ),
                  ),

                  // Categories Grid
                  if (state.categories.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _CategoriesEmptyView(onRefresh: provider.refresh),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md,
                        12,
                        AppSpacing.md,
                        AppSpacing.xxxl,
                      ),
                      sliver: SliverGrid(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              childAspectRatio: .88,
                            ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final category = state.categories[index];

                          return CategoryCard(
                            compact: true,
                            category: category,
                            onTap: () {
                              context.push(
                                AppRoutes.categoryProducts,
                                extra: CategoryProductsArguments(
                                  categoryId: category.id,
                                  categoryName: category.name,
                                ),
                              );
                            },
                          );
                        }, childCount: state.categories.length),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CategoriesLoadingView extends StatelessWidget {
  const _CategoriesLoadingView();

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CategoriesHeader(),

          const SizedBox(height: 8),

          const AppShimmer(
            width: double.infinity,
            height: 58,
            radius: AppRadius.xl,
          ),

          const SizedBox(height: 16),

          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 9,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: .88,
              ),
              itemBuilder: (_, __) => const AppShimmer(
                radius: AppRadius.lg,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoriesErrorView extends StatelessWidget {
  const _CategoriesErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 64, color: AppColors.grey500),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Unable to load categories',
              textAlign: TextAlign.center,
              style: AppTextStyles.headline3,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            PremiumButton(text: 'Retry', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}

class _CategoriesEmptyView extends StatelessWidget {
  const _CategoriesEmptyView({super.key, required this.onRefresh});

  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.lg,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.shopping_bag_outlined,
            size: 72,
            color: AppColors.grey500,
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'No categories available',
            textAlign: TextAlign.center,
            style: AppTextStyles.headline3,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Try refreshing to see the latest grocery collections.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          PremiumButton(text: 'Refresh', onPressed: onRefresh),
        ],
      ),
    );
  }
}
