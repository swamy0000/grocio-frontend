import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_spacing.dart';

import '../../data/models/order_details_model.dart';
import '../../data/models/order_status.dart';

import '../providers/orders_provider.dart';

import '../widgets/delivery_eta_countdown.dart';
import '../widgets/delivery_otp_card.dart';
import '../widgets/delivery_status_banner.dart';
import '../widgets/order_action_bar.dart';
import '../widgets/order_delivery_insights_card.dart';
import '../widgets/order_hero_card.dart';
import '../widgets/order_item_tile.dart';
import '../widgets/order_payment_card.dart';
import '../widgets/order_rider_card.dart';
import '../widgets/order_section_header.dart';
import '../widgets/order_summary_card.dart';
import '../widgets/order_timeline.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({super.key, required this.orderId});

  final int orderId;

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrdersProvider>().loadOrderDetails(widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrdersProvider>(
      builder: (_, provider, __) {
        final order = provider.orderDetails;

        if (provider.isLoading || order == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              _buildAppBar(context, order),

              _buildHero(order),

              _buildEta(),

              _buildStatusBanner(order),

              _buildRider(),

              _buildInsights(),

              _buildTimeline(order),

              if (order.status.showOtp) _buildOtp(order),

              _buildItems(order),

              _buildBill(order),

              _buildPayment(order),

              const SliverToBoxAdapter(child: SizedBox(height: 140)),
            ],
          ),

          bottomNavigationBar: OrderActionBar(order: order),
        );
      },
    );
  }
  //-------------------------------------------------------
  // APP BAR
  //-------------------------------------------------------

  Widget _buildAppBar(BuildContext context, OrderDetailsModel order) {
    return SliverAppBar(
      pinned: true,
      floating: false,
      expandedHeight: 120,

      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(order.orderNumber),

          Text(
            order.status.displayName,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  //-------------------------------------------------------
  // HERO
  //-------------------------------------------------------

  Widget _buildHero(OrderDetailsModel order) {
    return SliverPadding(
      padding: const EdgeInsets.all(AppSpacing.md),
      sliver: SliverToBoxAdapter(child: OrderHeroCard(order: order)),
    );
  }

  //-------------------------------------------------------
  // ETA
  //-------------------------------------------------------

  Widget _buildEta() {
    return const SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverToBoxAdapter(
        child: DeliveryEtaCountdown(remainingMinutes: 8),
      ),
    );
  }

  //-------------------------------------------------------
  // STATUS
  //-------------------------------------------------------

  Widget _buildStatusBanner(OrderDetailsModel order) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        0,
      ),
      sliver: SliverToBoxAdapter(
        child: DeliveryStatusBanner(
          title: order.status == "OUT_FOR_DELIVERY"
              ? "Your rider is on the way"
              : order.status.displayName,
          subtitle: "Updated just now",
          icon: order.status.icon,
        ),
      ),
    );
  }

  //-------------------------------------------------------
  // RIDER
  //-------------------------------------------------------

  Widget _buildRider() {
    return SliverPadding(
      padding: const EdgeInsets.all(AppSpacing.md),
      sliver: SliverToBoxAdapter(
        child: OrderRiderCard(onCall: () {}, onChat: () {}, onTrack: () {}),
      ),
    );
  }

  //-------------------------------------------------------
  // INSIGHTS
  //-------------------------------------------------------

  Widget _buildInsights() {
    return const SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverToBoxAdapter(child: OrderDeliveryInsightsCard()),
    );
  }
  //-------------------------------------------------------
  // TIMELINE
  //-------------------------------------------------------

  Widget _buildTimeline(OrderDetailsModel order) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
        0,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const OrderSectionHeader(title: "Delivery Journey"),

            const SizedBox(height: AppSpacing.md),

            OrderTimeline(status: order.status),
          ],
        ),
      ),
    );
  }

  //-------------------------------------------------------
  // OTP
  //-------------------------------------------------------

  Widget _buildOtp(OrderDetailsModel order) {
    return SliverPadding(
      padding: const EdgeInsets.all(AppSpacing.md),
      sliver: SliverToBoxAdapter(
        child: DeliveryOtpCard(otp: order.deliveryOtp),
      ),
    );
  }

  //-------------------------------------------------------
  // ITEMS
  //-------------------------------------------------------

  Widget _buildItems(OrderDetailsModel order) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OrderSectionHeader(title: "Items (${order.items.length})"),

            const SizedBox(height: AppSpacing.md),

            ...List.generate(order.items.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == order.items.length - 1 ? 0 : AppSpacing.md,
                ),
                child: OrderItemTile(item: order.items[index]),
              );
            }),
          ],
        ),
      ),
    );
  }

  //-------------------------------------------------------
  // BILL
  //-------------------------------------------------------

  Widget _buildBill(OrderDetailsModel order) {
    return SliverPadding(
      padding: const EdgeInsets.all(AppSpacing.md),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const OrderSectionHeader(title: "Bill Summary"),

            const SizedBox(height: AppSpacing.md),

            OrderSummaryCard(order: order),
          ],
        ),
      ),
    );
  }

  //-------------------------------------------------------
  // PAYMENT
  //-------------------------------------------------------

  Widget _buildPayment(OrderDetailsModel order) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.md,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const OrderSectionHeader(title: "Payment"),

            const SizedBox(height: AppSpacing.md),

            OrderPaymentCard(order: order),
          ],
        ),
      ),
    );
  }
}
