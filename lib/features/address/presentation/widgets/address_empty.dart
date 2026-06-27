import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';

class AddressEmpty extends StatelessWidget {
  const AddressEmpty({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.location_off_outlined,
              size: 72,
              color: Colors.grey.shade500,
            ),

            const SizedBox(
              height: AppSpacing.lg,
            ),

            const Text(
              "No Saved Addresses",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            Text(
              "Save your delivery address to place orders faster.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            FilledButton.icon(
              onPressed: () {
                context.push(
                  AppRoutes.addAddress,
                );
              },
              icon: const Icon(Icons.add),
              label: const Text(
                "Add Address",
              ),
            ),
          ],
        ),
      ),
    );
  }
}