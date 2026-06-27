import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_radius.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../data/models/banner_model.dart';

import '../../../../../shared/widgets/network/app_network_image.dart';

import 'banner_indicator.dart';

class HeroBannerSlider extends StatefulWidget {
  const HeroBannerSlider({super.key, required this.banners});

  final List<BannerModel> banners;

  @override
  State<HeroBannerSlider> createState() => _HeroBannerSliderState();
}

class _HeroBannerSliderState extends State<HeroBannerSlider> {
  int current = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) {
      return const SizedBox(height: 190);
    }

    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: widget.banners.length,

          itemBuilder: (context, index, realIndex) {
            final banner = widget.banners[index];

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppRadius.xl),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.xl),
                child: AppNetworkImage(
                  imageUrl: banner.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            );
          },

          options: CarouselOptions(
            height: 190,

            viewportFraction: 1,

            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            autoPlayAnimationDuration: const Duration(milliseconds: 600),
            autoPlayCurve: Curves.easeOutCubic,

            enlargeCenterPage: false,
            clipBehavior: Clip.none,
            onPageChanged: (index, reason) {
              setState(() {
                current = index;
              });
            },
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        BannerIndicator(
          count: widget.banners.length,

          current: current,

          activeColor: AppColors.primary,
        ),
      ],
    );
  }
}
