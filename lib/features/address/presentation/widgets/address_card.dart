import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/features/address/presentation/state/address_action.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../data/models/address_model.dart';

import '../models/address_form_arguments.dart';
import '../models/address_type.dart';
import '../providers/addresses_provider.dart';

class AddressCard extends StatelessWidget {
  const AddressCard({super.key, required this.address});

  final AddressModel address;

  @override
  Widget build(BuildContext context) {
    return Consumer<AddressesProvider>(
      builder: (_, provider, __) {
        final type = AddressTypeExtension.fromString(address.title);

        final processing = provider.isProcessing(address.addressId);

        final deleting =
            processing && provider.state.action == AddressAction.deleting;

        final updating =
            processing && provider.state.action == AddressAction.updating;

        final settingDefault =
            processing && provider.state.action == AddressAction.settingDefault;

        return AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: processing ? .7 : 1,
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: address.isDefault
                    ? AppColors.primary
                    : Colors.grey.shade300,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //--------------------------------------------------
                  // HEADER
                  //--------------------------------------------------
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: type.color.withValues(alpha: .12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(type.icon, color: type.color),
                      ),

                      const SizedBox(width: AppSpacing.md),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(type.label, style: AppTextStyles.titleMedium),

                            Text(
                              address.receiverName,
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ),

                      if (address.isDefault)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: .10),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "DEFAULT",
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  //--------------------------------------------------
                  // ADDRESS
                  //--------------------------------------------------
                  Text(address.flatNo, style: AppTextStyles.bodyMedium),

                  const SizedBox(height: 4),

                  Text(
                    address.formattedAddress,
                    style: AppTextStyles.bodySmall,
                  ),

                  if (address.landmark.trim().isNotEmpty) ...[
                    const SizedBox(height: 6),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.place_outlined,
                          size: 18,
                          color: Colors.grey,
                        ),

                        const SizedBox(width: 6),

                        Expanded(
                          child: Text(
                            address.landmark,
                            style: AppTextStyles.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ],

                  const SizedBox(height: AppSpacing.sm),

                  Row(
                    children: [
                      const Icon(
                        Icons.phone_outlined,
                        size: 18,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 6),

                      Expanded(
                        child: Text(
                          address.receiverPhone.trim().isEmpty
                              ? "-"
                              : address.receiverPhone,
                          style: AppTextStyles.bodySmall,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  const Divider(height: 1),

                  const SizedBox(height: AppSpacing.sm),

                  //--------------------------------------------------
                  // ACTIONS
                  //--------------------------------------------------

                  //--------------------------------------------------
                  // ACTIONS
                  //--------------------------------------------------
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: deleting || updating || settingDefault
                            ? null
                            : () async {
                                final updated = await context.push<bool>(
                                  AppRoutes.editAddress,
                                  extra: AddressFormArguments(address: address),
                                );

                                if (updated == true && context.mounted) {
                                  provider.loadAddresses(forceRefresh: true);
                                }
                              },
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text("Edit"),
                      ),

                      const SizedBox(width: 8),

                      TextButton.icon(
                        onPressed: deleting
                            ? null
                            : () async {
                                final confirmed = await showDialog<bool>(
                                  context: context,
                                  builder: (_) {
                                    return AlertDialog(
                                      title: const Text("Delete Address?"),
                                      content: const Text(
                                        "Are you sure you want to delete this address?",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context, false);
                                          },
                                          child: const Text("Cancel"),
                                        ),
                                        FilledButton(
                                          onPressed: () {
                                            Navigator.pop(context, true);
                                          },
                                          child: const Text("Delete"),
                                        ),
                                      ],
                                    );
                                  },
                                );

                                if (confirmed != true) {
                                  return;
                                }

                                final success = await provider.deleteAddress(
                                  address.addressId,
                                );

                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      success
                                          ? "Address deleted successfully."
                                          : provider.errorMessage ??
                                                "Unable to delete address.",
                                    ),
                                  ),
                                );
                              },
                        icon: deleting
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.delete_outline, size: 18),
                        label: const Text("Delete"),
                      ),
                    ],
                  ),

                  if (!address.isDefault) ...[
                    const SizedBox(height: AppSpacing.md),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: settingDefault
                            ? null
                            : () async {
                                final success = await provider.setDefault(
                                  address.addressId,
                                );

                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      success
                                          ? "Default address updated."
                                          : provider.errorMessage ??
                                                "Unable to update address.",
                                    ),
                                  ),
                                );
                              },
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text("Use this Address"),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
