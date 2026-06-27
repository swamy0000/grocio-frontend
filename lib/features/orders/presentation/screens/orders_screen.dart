import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_spacing.dart';

import '../providers/orders_provider.dart';
import '../state/orders_state.dart';

import '../widgets/active_order_hero.dart';
import '../widgets/empty_orders.dart';
import '../widgets/order_card.dart';
import '../widgets/order_loading.dart';
import '../widgets/orders_header.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<OrdersProvider>();

      await provider.loadOrders();

      if (!mounted) return;

      _tabController.index = provider.selectedTab.index;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrdersProvider>(
      builder: (_, provider, __) {
        return Scaffold(
          appBar: _buildAppBar(provider),

          body: RefreshIndicator(
            onRefresh: provider.refresh,
            child: _buildBody(provider),
          ),
        );
      },
    );
  }
  //---------------------------------------------------------
  // APP BAR
  //---------------------------------------------------------

  PreferredSizeWidget _buildAppBar(OrdersProvider provider) {
    return AppBar(
      title: const Text("My Orders"),
      centerTitle: false,
      elevation: 0,

      bottom: TabBar(
        controller: _tabController,

        onTap: (index) {
          switch (index) {
            case 0:
              provider.changeTab(OrderTab.active);
              break;

            case 1:
              provider.changeTab(OrderTab.completed);
              break;

            case 2:
              provider.changeTab(OrderTab.cancelled);
              break;
          }
        },

        tabs: const [
          Tab(text: "Active"),
          Tab(text: "Completed"),
          Tab(text: "Cancelled"),
        ],
      ),
    );
  }

  //---------------------------------------------------------
  // BODY
  //---------------------------------------------------------

  Widget _buildBody(OrdersProvider provider) {
    if (provider.isLoading && provider.orders.isEmpty) {
      return const OrderLoading();
    }

    if (provider.orders.isEmpty) {
      return const EmptyOrders();
    }

    return _buildOrders(provider);
  }
  //---------------------------------------------------------
  // ORDERS LIST
  //---------------------------------------------------------

  Widget _buildOrders(OrdersProvider provider) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      children: [
        //-----------------------------------------------
        // Header
        //-----------------------------------------------
        OrdersHeader(orderCount: provider.orders.length),

        //-----------------------------------------------
        // Active Order Hero
        //-----------------------------------------------
        if (provider.selectedTab == OrderTab.active &&
            provider.orders.isNotEmpty)
          _buildActiveHero(provider),

        //-----------------------------------------------
        // Recent Orders
        //-----------------------------------------------
        _buildRecentOrdersTitle(provider),

        //-----------------------------------------------
        // Cards
        //-----------------------------------------------
        _buildOrdersList(provider),

        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }

  //---------------------------------------------------------
  // ACTIVE HERO
  //---------------------------------------------------------

  Widget _buildActiveHero(OrdersProvider provider) {
    final active = provider.orders.first;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.lg,
      ),
      child: ActiveOrderHero(
        title: active.subtitle,
        eta: "8 mins",
        progress: .72,
        storeName: "Grocio Fresh Store",
        status: active.status,
        lastUpdated: "Updated just now",
        onTrack: () {
          // TODO
        },
      ),
    );
  }

  //---------------------------------------------------------
  // TITLE
  //---------------------------------------------------------

  Widget _buildRecentOrdersTitle(OrdersProvider provider) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.md,
      ),
      child: Row(
        children: [
          Text(
            provider.selectedTab == OrderTab.active
                ? "Active Orders"
                : provider.selectedTab == OrderTab.completed
                ? "Completed Orders"
                : "Cancelled Orders",
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text(
              "${provider.orders.length}",
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }

  //---------------------------------------------------------
  // ORDER LIST
  //---------------------------------------------------------

  Widget _buildOrdersList(OrdersProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: List.generate(
          provider.orders.length,
          (index) => _buildOrderCard(provider, index),
        ),
      ),
    );
  }

  //---------------------------------------------------------
  // SINGLE CARD
  //---------------------------------------------------------

  Widget _buildOrderCard(OrdersProvider provider, int index) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: index == provider.orders.length - 1 ? 0 : AppSpacing.md,
      ),
      child: OrderCard(order: provider.orders[index]),
    );
  }
}
