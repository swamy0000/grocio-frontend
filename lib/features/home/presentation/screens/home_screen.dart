import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:grocio/shared/widgets/animations/animated_section.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/enums/view_state.dart';
import '../../../../core/theme/app_spacing.dart';

import '../providers/home_provider.dart';

import '../widgets/banner/hero_banner_slider.dart';
import '../widgets/category/category_list.dart';
import '../widgets/header/home_app_bar.dart';
import '../widgets/offer/offer_strip.dart';
import '../widgets/product/product_section.dart';
import '../widgets/search/home_search_bar.dart';
import '../widgets/search/sticky_search_delegate.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadHome();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Consumer<HomeProvider>(
          builder: (context, provider, _) {
            final state = provider.state;
            final header = state.header;

            //--------------------------------------------------
            // Loading
            //--------------------------------------------------

            if (provider.isLoading && !provider.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            //--------------------------------------------------
            // Error
            //--------------------------------------------------

            if (state.state == ViewState.error && !provider.hasData) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.cloud_off_rounded,
                        size: 70,
                        color: Colors.grey,
                      ),

                      const SizedBox(height: AppSpacing.lg),

                      Text(
                        state.errorMessage ?? "Unable to load Home",
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: AppSpacing.xl),

                      FilledButton(
                        onPressed: provider.loadHome,
                        child: const Text("Retry"),
                      ),
                    ],
                  ),
                ),
              );
            }

            //--------------------------------------------------
            // Success
            //--------------------------------------------------

            return RefreshIndicator(
              onRefresh: provider.refresh,

              child: CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),

                slivers: [
                  //--------------------------------------------------
                  // Header
                  //--------------------------------------------------
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        0,
                      ),
                      child: HomeAppBar(
                        deliveryTime: header?.deliveryTime ?? "10 mins",

                        addressTitle: header?.addressTitle ?? "Select Address",

                        addressSubtitle:
                            header?.addressSubtitle ??
                            "Select delivery address",

                        userName: header?.userName ?? "Guest",

                        notificationCount: header?.notificationCount ?? 0,

                        profileImage: header?.profileImage,

                        onAddressTap: () {
                          context.push(AppRoutes.addresses);
                        },

                        onNotificationTap: () {},

                        onProfileTap: () {
                          context.push(AppRoutes.profile);
                        },
                      ),
                    ),
                  ),

                  //--------------------------------------------------
                  // Sticky Search
                  //--------------------------------------------------
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: StickySearchDelegate(
                      child: HomeSearchBar(onTap: () {}, onVoiceTap: () {}),
                    ),
                  ),

                  //--------------------------------------------------
                  // Content
                  //--------------------------------------------------
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        //--------------------------------------------------
                        // Offer
                        //--------------------------------------------------
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg,
                            12,
                            AppSpacing.lg,
                            0,
                          ),
                          child: OfferStrip(
                            title: "Flat ₹150 OFF",

                            subtitle: "Use NEW150 on your first order",

                            actionText: "Claim",

                            onTap: () {},
                          ),
                        ),

                        const SizedBox(height: AppSpacing.xl),

                        //--------------------------------------------------
                        // Banner
                        //--------------------------------------------------
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: HeroBannerSlider(banners: state.banners),
                        ),

                        const SizedBox(height: AppSpacing.xxl),

                        //--------------------------------------------------
                        // Categories
                        //--------------------------------------------------
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg,
                            0,
                            AppSpacing.lg,
                            4,
                          ),
                          child: CategoryList(categories: state.categories),
                          
                        ),

                        const SizedBox(height: AppSpacing.xxl),

                        //--------------------------------------------------
                        // Products
                        //--------------------------------------------------
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                          ),
                          child: Column(
                            children: state.sections.asMap().entries.map((
                              entry,
                            ) {
                              return AnimatedSection(
                                index: entry.key,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppSpacing.xxl,
                                  ),
                                  child: ProductSection(section: entry.value),
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 120),
                      ],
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
