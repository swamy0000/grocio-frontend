import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';

class DynamicCartDock extends StatelessWidget {
  const DynamicCartDock({
    super.key,
    required this.itemCount,
    required this.totalAmount,
    required this.expanded,
    required this.bounce,
    required this.isRightSide,
    required this.onTap,
  });

  final int itemCount;
  final double totalAmount;
  final bool expanded;
  final bool bounce;
  final bool isRightSide;
  final VoidCallback onTap;

  static const double _collapsedWidth = 60;
  static const double _expandedWidth = 205;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,

      //------------------------------------------------------
      // Move only while expanded on right side
      //------------------------------------------------------

      transform: Matrix4.translationValues(
        isRightSide && expanded
            ? -(_expandedWidth - _collapsedWidth)
            : 0,
        0,
        0,
      ),

      child: AnimatedScale(
        duration: const Duration(milliseconds: 220),
        curve: Curves.elasticOut,
        scale: bounce ? 1.10 : 1,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              height: 60,
              width: expanded
                  ? _expandedWidth
                  : _collapsedWidth,
              decoration: BoxDecoration(
                color: const Color(0xff1D1D1F),
                borderRadius:
                    BorderRadius.circular(100),
                boxShadow: [
                  BoxShadow(
                    color:
                        Colors.black.withOpacity(.25),
                    blurRadius: 36,
                    spreadRadius: 2,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),

              //--------------------------------------------------
              // Content
              //--------------------------------------------------

              child: AnimatedSwitcher(
                duration:
                    const Duration(milliseconds: 180),
                child: expanded
                    ? Padding(
                        key: const ValueKey(
                          "expanded",
                        ),
                        padding:
                            const EdgeInsets.symmetric(
                              horizontal: 18,
                            ),
                        child: Row(
                          children: [
                            _buildIcon(),

                            const SizedBox(width: 14),

                            Expanded(
                              child: Text(
                                "$itemCount Item${itemCount > 1 ? "s" : ""} • ₹${totalAmount.toStringAsFixed(0)}",
                                maxLines: 1,
                                overflow:
                                    TextOverflow.ellipsis,
                                style: AppTextStyles
                                    .bodyMedium
                                    .copyWith(
                                      color:
                                          Colors.white,
                                      fontWeight:
                                          FontWeight.w700,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Center(
                        key: const ValueKey(
                          "collapsed",
                        ),
                        child: _buildIcon(),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const Icon(
          Icons.shopping_cart_checkout_rounded,
          color: Colors.white,
          size: 26,
        ),

        if (itemCount > 0)
          Positioned(
            top: -7,
            right: -7,
            child: AnimatedScale(
              duration:
                  const Duration(milliseconds: 180),
              scale: bounce ? 1.20 : 1,
              child: Container(
                constraints:
                    const BoxConstraints(
                      minHeight: 19,
                      minWidth: 19,
                    ),
                padding:
                    const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                decoration: const BoxDecoration(
                  color: Color(0xffFF3B30),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    itemCount > 99
                        ? "99+"
                        : "$itemCount",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}