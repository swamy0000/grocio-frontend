import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_spacing.dart';

import '../providers/wallet_provider.dart';

import '../widgets/wallet_balance_card.dart';
import '../widgets/wallet_empty.dart';
import '../widgets/wallet_help_card.dart';
import '../widgets/wallet_loading.dart';
import '../widgets/wallet_quick_add_card.dart';
import '../widgets/wallet_transaction_list.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({
    super.key,
  });

  @override
  State<WalletScreen> createState() =>
      _WalletScreenState();
}

class _WalletScreenState
    extends State<WalletScreen> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      context.read<WalletProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Consumer<WalletProvider>(
      builder: (_, provider, __) {

        return Scaffold(

          body: RefreshIndicator(

            onRefresh: provider.refresh,

            child: CustomScrollView(

              physics:
                  const AlwaysScrollableScrollPhysics(),

              slivers: [

                //--------------------------------------------------
                // AppBar
                //--------------------------------------------------

                const SliverAppBar(

                  pinned: true,

                  floating: false,

                  title: Text(
                    "Wallet",
                  ),

                  centerTitle: false,

                ),

                //--------------------------------------------------
                // Loading
                //--------------------------------------------------

                if (provider.isLoading &&
                    provider.wallet == null)

                  const SliverFillRemaining(
                    child: WalletLoading(),
                  )

                else ...[

                  //--------------------------------------------------
                  // Balance
                  //--------------------------------------------------

                  SliverPadding(

                    padding:
                        const EdgeInsets.all(
                      AppSpacing.md,
                    ),

                    sliver:
                        SliverToBoxAdapter(

                      child:
                          WalletBalanceCard(
                        wallet:
                            provider.wallet!,
                      ),

                    ),

                  ),

                  //--------------------------------------------------
                  // Quick Add
                  //--------------------------------------------------

                  SliverPadding(

                    padding:
                        const EdgeInsets.symmetric(
                      horizontal:
                          AppSpacing.md,
                    ),

                    sliver:
                        SliverToBoxAdapter(

                      child:
                          WalletQuickAddCard(),

                    ),

                  ),

                  //--------------------------------------------------
                  // Transactions
                  //--------------------------------------------------

                  SliverPadding(

                    padding:
                        const EdgeInsets.all(
                      AppSpacing.md,
                    ),

                    sliver:
                        SliverToBoxAdapter(

                      child:
                          provider.transactions
                                  .isEmpty
                              ? const WalletEmpty()
                              : WalletTransactionList(
                                  transactions:
                                      provider
                                          .transactions,
                                ),

                    ),

                  ),

                  //--------------------------------------------------
                  // Help
                  //--------------------------------------------------

                  const SliverPadding(

                    padding: EdgeInsets.only(

                      left:
                          AppSpacing.md,

                      right:
                          AppSpacing.md,

                      bottom:
                          AppSpacing.xxl,

                    ),

                    sliver:
                        SliverToBoxAdapter(

                      child:
                          WalletHelpCard(),

                    ),

                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}