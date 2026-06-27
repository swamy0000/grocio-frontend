import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../../address/data/models/address_model.dart';
import '../../../address/presentation/models/address_form_arguments.dart';
import '../../../address/presentation/providers/addresses_provider.dart';

class DeliveryInfoCard extends StatelessWidget {
  const DeliveryInfoCard({super.key});

  Future<void> _openAddresses(
    BuildContext context,
    AddressesProvider provider,
  ) async {
    final selected = await context.push<AddressModel>(
      AppRoutes.addresses,
      extra: const AddressFormArguments(returnSelection: true),
    );

    if (selected == null) {
      return;
    }

    provider.selectAddress(selected);
  }

  Future<void> _addAddress(
    BuildContext context,
    AddressesProvider provider,
  ) async {
    final refresh = await context.push<bool>(
      AppRoutes.addAddress,
      extra: const AddressFormArguments(),
    );

    if (refresh == true) {
      await provider.loadAddresses();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AddressesProvider>(
      builder: (_, provider, __) {

        final AddressModel? address = provider.selectedAddress;

        //--------------------------------------------------
        // No Address
        //--------------------------------------------------

        if (address == null) {
          return Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.softBorder),
            ),
            child: Row(
              children: [
                const Icon(Icons.location_off, size: 42),

                const SizedBox(width: AppSpacing.md),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Delivery Address", style: AppTextStyles.title3),

                      const SizedBox(height: 4),

                      Text(
                        "No delivery address added",
                        style: AppTextStyles.bodyMedium,
                      ),

                      const SizedBox(height: 10),

                      OutlinedButton.icon(
                        onPressed: () => _addAddress(context, provider),
                        icon: const Icon(Icons.add),
                        label: const Text("Add Address"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        //--------------------------------------------------
        // Address Available
        //--------------------------------------------------
        //--------------------------------------------------
        // Address Available
        //--------------------------------------------------

        return Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.softBorder),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.location_on, size: 24),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: AppTextStyles.bodyMedium,
                              children: [
                                const TextSpan(text: "Deliver to "),

                                TextSpan(
                                  text: address.title,
                                  style: AppTextStyles.title3.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        TextButton.icon(
                          onPressed: () => _openAddresses(context, provider),
                          icon: const Icon(Icons.swap_horiz, size: 18),
                          label: const Text("Change"),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Text(
                      address.shortAddress,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
