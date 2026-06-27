import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/app/app_routes.dart';
import 'package:grocio/core/payment/checkout_flow_result.dart';
import 'package:grocio/features/checkout/data/models/payment_arguments.dart';
import 'package:grocio/features/order_success/presentation/models/order_success_arguments.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../providers/checkout_provider.dart';
import '../widgets/payment_amount_card.dart';
import '../widgets/payment_button.dart';
import '../widgets/payment_method_tile.dart';
import '../widgets/payment_secure_info.dart';
import '../widgets/payment_shimmer.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key, required this.arguments});

  final PaymentArguments arguments;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CheckoutProvider>().loadPaymentMethods();
    });
  }

  Future<void> _pay() async {
    FocusScope.of(context).unfocus();

    final provider = context.read<CheckoutProvider>();

    final result = await provider.pay(addressId: widget.arguments.addressId);

    if (!mounted) return;

    switch (result.status) {
      //------------------------------------------------------
      // Success
      //------------------------------------------------------

      case CheckoutFlowStatus.success:
        final checkout = provider.checkoutResponse!;

        context.go(
          AppRoutes.orderSuccess,
          extra: OrderSuccessArguments(
            orderNumber: checkout.orderNumber,
            amount: checkout.payableAmount,
            paymentMethod: provider.selectedPaymentName ?? "",
          ),
        );
        break;

      //------------------------------------------------------
      // Cancelled
      //------------------------------------------------------

      case CheckoutFlowStatus.cancelled:
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Payment cancelled.")));
        break;

      //------------------------------------------------------
      // Failed
      //------------------------------------------------------

      case CheckoutFlowStatus.failed:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result.message ?? "Payment failed.")),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final checkout = context.watch<CheckoutProvider>();

    final cart = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: false,
        title: const Text("Payment"),
      ),

      bottomNavigationBar: PaymentButton(
        amount: widget.arguments.payableAmount,
        loading: checkout.isLoading,
        onPressed: _pay,
      ),

      body: SafeArea(
        child: checkout.isLoading && !checkout.hasMethods
            ? const PaymentShimmer()
            : ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  //------------------------------------------------
                  // Amount
                  //------------------------------------------------
                  PaymentAmountCard(amount: widget.arguments.payableAmount),

                  const SizedBox(height: 28),

                  //------------------------------------------------
                  // Title
                  //------------------------------------------------
                  const Text(
                    "Choose Payment Method",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),

                  const SizedBox(height: 18),

                  //------------------------------------------------
                  // Methods
                  //------------------------------------------------
                  ...checkout.paymentMethods.map(
                    (method) => PaymentMethodTile(
                      method: method,
                      selected: checkout.isSelected(method),
                      onTap: () {
                        checkout.selectMethod(method);
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  //------------------------------------------------
                  // Secure
                  //------------------------------------------------
                  const PaymentSecureInfo(),

                  const SizedBox(height: 100),
                ],
              ),
      ),
    );
  }
}
