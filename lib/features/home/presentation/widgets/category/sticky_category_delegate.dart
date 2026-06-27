import 'package:flutter/material.dart';

class StickyCategoryDelegate extends SliverPersistentHeaderDelegate {
  StickyCategoryDelegate({
    required this.child,
  });

  final Widget child;

  @override
  double get minExtent => 62;

  @override
  double get maxExtent => 62;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      alignment: Alignment.center,
      child: child,
    );
  }

  @override
  bool shouldRebuild(
    StickyCategoryDelegate oldDelegate,
  ) {
    return oldDelegate.child != child;
  }
}