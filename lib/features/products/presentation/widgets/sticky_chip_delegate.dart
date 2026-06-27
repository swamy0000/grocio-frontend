import 'package:flutter/material.dart';

class StickyChipDelegate extends SliverPersistentHeaderDelegate {
  StickyChipDelegate({
    required this.child,
    this.height = 52,
  });

  final Widget child;
  final double height;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: child,
    );
  }

  @override
  bool shouldRebuild(
    covariant StickyChipDelegate oldDelegate,
  ) {
    return child != oldDelegate.child ||
        height != oldDelegate.height;
  }
}