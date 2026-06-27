import 'package:flutter/material.dart';

class StickySearchDelegate extends SliverPersistentHeaderDelegate {
  StickySearchDelegate({
    required this.child,
  });

  final Widget child;

  @override
  double get minExtent => 72;

  @override
  double get maxExtent => 72;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final pinned = overlapsContent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Material(
        elevation: pinned ? 3 : 0,
        borderRadius: BorderRadius.circular(18),
        color: Colors.transparent,
        child: child,
      ),
    );
  }

  @override
  bool shouldRebuild(
    StickySearchDelegate oldDelegate,
  ) {
    return false;
  }
}