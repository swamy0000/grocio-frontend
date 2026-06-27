import 'package:flutter/material.dart';

import '../../../../../shared/widgets/common/profile_tile.dart';

class AccountSection extends StatelessWidget {
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //----------------------------------------------------------
        // Notifications
        //----------------------------------------------------------
        ProfileTile(
          title: "Notifications",
          subtitle: "Offers, order updates & reminders",
          icon: Icons.notifications_outlined,
          onTap: () {
            // TODO
          },
        ),

        //----------------------------------------------------------
        // Payment Methods
        //----------------------------------------------------------
        ProfileTile(
          title: "Payment Methods",
          subtitle: "UPI, Cards & Wallet",
          icon: Icons.account_balance_wallet_outlined,
          onTap: () {
            // TODO
          },
        ),

        //----------------------------------------------------------
        // Transactions
        //----------------------------------------------------------
        ProfileTile(
          title: "Transactions",
          subtitle: "Wallet & payment history",
          icon: Icons.receipt_long_outlined,
          onTap: () {
            // TODO
          },
        ),

        //----------------------------------------------------------
        // Coupons
        //----------------------------------------------------------

        // ProfileTile(
        //   title: "Coupons",
        //   subtitle: "Available offers & promo codes",
        //   icon: Icons.local_offer_outlined,
        //   onTap: () {
        //     // TODO
        //   },
        // ),
      ],
    );
  }
}
