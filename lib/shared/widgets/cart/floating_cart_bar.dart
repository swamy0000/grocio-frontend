import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

import '../../../features/cart/presentation/providers/cart_provider.dart';

class FloatingCartBar extends StatelessWidget {
  const FloatingCartBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (_, cart, __) {
        final visible = cart.itemCount > 0;

        return IgnorePointer(
          ignoring: !visible,
          child: AnimatedSlide(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            offset: visible
                ? Offset.zero
                : const Offset(0, 1.4),
            child: AnimatedOpacity(
              duration:
                  const Duration(milliseconds: 220),
              opacity: visible ? 1 : 0,
              child: SafeArea(
                minimum: const EdgeInsets.all(
                  AppSpacing.lg,
                ),
                child: Material(
                  elevation: 14,
                  color: Colors.black,
                  borderRadius:
                      BorderRadius.circular(
                    AppRadius.xl,
                  ),
                  child: InkWell(
                    borderRadius:
                        BorderRadius.circular(
                      AppRadius.xl,
                    ),
                    onTap: () {
                      context.push(
                        AppRoutes.cart,
                      );
                    },
                    child: Container(
                      height: 64,
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal:
                            AppSpacing.lg,
                      ),
                      child: Row(
                        children: [

                          //--------------------------------
                          // Item Count
                          //--------------------------------

                          Container(
                            width: 34,
                            height: 34,
                            decoration:
                                const BoxDecoration(
                              color: Colors.white,
                              shape:
                                  BoxShape.circle,
                            ),
                            alignment:
                                Alignment.center,
                            child: Text(
                              cart.itemCount
                                  .toString(),
                              style:
                                  AppTextStyles
                                      .titleMedium
                                      .copyWith(
                                color:
                                    Colors.black,
                                fontWeight:
                                    FontWeight
                                        .w800,
                              ),
                            ),
                          ),

                          const SizedBox(
                            width: AppSpacing.md,
                          ),

                          //--------------------------------
                          // Amount
                          //--------------------------------

                          Expanded(
                            child: Column(
                              mainAxisAlignment:
                                  MainAxisAlignment
                                      .center,
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [

                                Text(
                                  "${cart.itemCount} Item${cart.itemCount > 1 ? "s" : ""}",
                                  style:
                                      AppTextStyles
                                          .bodySmall
                                          .copyWith(
                                    color:
                                        Colors.white70,
                                  ),
                                ),

                                const SizedBox(
                                  height: 2,
                                ),

                                Text(
                                  "₹${cart.totalAmount.toStringAsFixed(0)}",
                                  style:
                                      AppTextStyles
                                          .title2
                                          .copyWith(
                                    color:
                                        Colors.white,
                                    fontWeight:
                                        FontWeight
                                            .w800,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          //--------------------------------
                          // CTA
                          //--------------------------------

                          Row(
                            children: [

                              Text(
                                "View Cart",
                                style:
                                    AppTextStyles
                                        .titleMedium
                                        .copyWith(
                                  color:
                                      Colors.white,
                                ),
                              ),

                              const SizedBox(
                                width: 4,
                              ),

                              const Icon(
                                Icons
                                    .arrow_forward_rounded,
                                color:
                                    Colors.white,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}