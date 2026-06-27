import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/app/app_routes.dart';
import 'package:grocio/features/wallet/presentation/widgets/wallet_add_money_sheet.dart';
import 'package:provider/provider.dart';

import '../../../../core/enums/view_state.dart';
import '../../../../core/theme/app_spacing.dart';

import '../../../../shared/widgets/common/profile_section.dart';

import '../providers/profile_provider.dart';

import '../widgets/header/profile_header.dart';
import '../widgets/loading/profile_loading.dart';
import '../widgets/logout/logout_tile.dart';
import '../widgets/quick_actions/quick_actions_grid.dart';
import '../widgets/sections/account_section.dart';
import '../widgets/sections/support_section.dart';
import '../widgets/streak/streak_card.dart';
import '../widgets/wallet/wallet_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileProvider>().loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (_, provider, __) {
        //--------------------------------------------------
        // Loading
        //--------------------------------------------------

        if (provider.state.state == ViewState.loading) {
          return const ProfileLoading();
        }

        //--------------------------------------------------
        // Error
        //--------------------------------------------------

        if (provider.state.state == ViewState.error) {
          return Scaffold(
            appBar: AppBar(title: const Text("Profile")),
            body: Center(
              child: ElevatedButton(
                onPressed: provider.refresh,
                child: const Text("Retry"),
              ),
            ),
          );
        }

        final profile = provider.profile!;

        //--------------------------------------------------
        // Success
        //--------------------------------------------------

        return Scaffold(
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: provider.refresh,

              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),

                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(AppSpacing.md),

                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        ProfileHeader(
                          greeting: provider.greeting,
                          profile: profile,
                          onEdit: () {
                            context.push(AppRoutes.editProfile);
                          },
                        ),

                        ProfileSection(
                          title: "Wallet",
                          child: WalletCard(
                            balance: profile.walletBalance,

                            onTap: () {
                              context.push(AppRoutes.wallet);
                            },

                            onAddMoney: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                builder: (_) => const WalletAddMoneySheet(),
                              );
                            },
                          ),
                        ),

                        ProfileSection(
                          title: "Shopping Streak",
                          child: StreakCard(streak: profile.streakCount),
                        ),

                        const ProfileSection(
                          title: "Quick Actions",
                          child: QuickActionsGrid(),
                        ),

                        const ProfileSection(
                          title: "Account",
                          child: AccountSection(),
                        ),

                        const ProfileSection(
                          title: "Support",
                          child: SupportSection(),
                        ),

                        ProfileSection(
                          title: "",
                          child: LogoutTile(onLogout: () {}),
                        ),

                        const SizedBox(height: 50),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
