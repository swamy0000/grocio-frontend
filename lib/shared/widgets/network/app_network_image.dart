import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../loading/app_shimmer.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.padding = EdgeInsets.zero,
    this.radius = AppRadius.lg,
    this.backgroundColor = AppColors.grey50,
  });

  final String? imageUrl;

  final double? width;
  final double? height;

  final double radius;

  final EdgeInsets padding;

  final BoxFit fit;

  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: width,
        height: height,
        color: backgroundColor,
        child: Padding(
          padding: padding,
          child: CachedNetworkImage(
            imageUrl: imageUrl ?? "",
            fit: fit,

            placeholder: (_, __) {
              return AppShimmer(
                width: width,
                height: height,
                radius: radius,
              );
            },

            errorWidget: (_, __, ___) {
              return const Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: AppColors.grey400,
                  size: 36,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}