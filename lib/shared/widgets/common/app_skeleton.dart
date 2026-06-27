import 'package:flutter/material.dart';
import 'package:grocio/shared/widgets/loading/app_shimmer.dart';

import '../../../core/theme/app_radius.dart';

class AppSkeleton {
  const AppSkeleton._();

  static Widget line({
    double? width,
    double height = 14,
  }) {
    return AppShimmer(
      width: width,
      height: height,
      radius: AppRadius.md,
    );
  }

  static Widget title({
    double width = 160,
  }) {
    return AppShimmer(
      width: width,
      height: 22,
      radius: AppRadius.md,
    );
  }

  static Widget button({
    double? width,
    double height = 46,
  }) {
    return AppShimmer(
      width: width,
      height: height,
      radius: AppRadius.lg,
    );
  }

  static Widget image({
    double size = 60,
  }) {
    return AppShimmer(
      width: size,
      height: size,
      radius: AppRadius.lg,
    );
  }

  static Widget circle({
    double size = 40,
  }) {
    return AppShimmer(
      width: size,
      height: size,
      shape: BoxShape.circle,
    );
  }

  static Widget card({
    Widget? child,
  }) {
    return AppShimmer(
      padding: const EdgeInsets.all(16),
      radius: AppRadius.xxl,
      child: child,
    );
  }
}