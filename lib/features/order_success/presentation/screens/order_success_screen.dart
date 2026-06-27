import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_routes.dart';

import '../../../../core/theme/app_spacing.dart';

import '../models/order_success_arguments.dart';

import '../widgets/order_action_buttons.dart';
import '../widgets/order_info_card.dart';
import '../widgets/success_animation.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({
    super.key,
    required this.arguments,
  });

  final OrderSuccessArguments arguments;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,

        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(
              AppSpacing.lg,
            ),
            child: Column(
              children: [
                const SizedBox(height: 24),

                //------------------------------------------
                // Success Animation
                //------------------------------------------

                const SuccessAnimation(
                  title: "Order Confirmed",
                  subtitle:
                      "Thank you! Your order has been placed successfully.",
                ),

                const SizedBox(height: 40),

                //------------------------------------------
                // Order Info
                //------------------------------------------

                OrderInfoCard(
                  orderNumber:
                      arguments.orderNumber,
                  amount: arguments.amount,
                  paymentMethod:
                      arguments.paymentMethod,
                ),

                const SizedBox(height: 36),

                //------------------------------------------
                // Buttons
                //------------------------------------------

                OrderActionButtons(
                  onTrackOrder: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Order tracking will be available soon.",
                        ),
                      ),
                    );
                  },

                  onContinueShopping: () {
                    context.go(AppRoutes.main);
                  },
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}