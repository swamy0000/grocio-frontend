import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/features/address/data/models/address_model.dart';
import 'package:grocio/features/address/presentation/models/address_form_arguments.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';

import '../providers/addresses_provider.dart';

import '../widgets/address_card.dart';
import '../widgets/address_empty.dart';
import '../widgets/address_loading.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({
    super.key,
    this.arguments = const AddressFormArguments(),
  });

  final AddressFormArguments arguments;

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AddressesProvider>().loadAddresses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AddressesProvider>(
      builder: (_, provider, __) {
        return Scaffold(
          appBar: AppBar(title: const Text("My Addresses")),

          floatingActionButton: widget.arguments.returnSelection
              ? null
              : FloatingActionButton.extended(
                  heroTag: "addAddress",

                  onPressed: () async {
                    final added = await context.push<bool>(
                      AppRoutes.addAddress,
                    );

                    if (added == true && mounted) {
                      provider.loadAddresses(forceRefresh: true);
                    }
                  },

                  icon: const Icon(Icons.add),

                  label: const Text("Add Address"),
                ),

          body: RefreshIndicator(
            onRefresh: provider.refresh,

            child: Builder(
              builder: (_) {
                //--------------------------------------------------
                // Loading
                //--------------------------------------------------

                if (provider.isLoading && provider.addresses.isEmpty) {
                  return const AddressLoading();
                }

                //--------------------------------------------------
                // Empty
                //--------------------------------------------------

                if (provider.addresses.isEmpty) {
                  return const AddressEmpty();
                }

                //--------------------------------------------------
                // List
                //--------------------------------------------------

                return ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),

                  padding: const EdgeInsets.all(AppSpacing.md),

                  itemCount: provider.addresses.length,

                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppSpacing.md),

                  itemBuilder: (_, index) {
                    final address = provider.addresses[index];

                    if (widget.arguments.returnSelection) {
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          provider.selectAddress(address);
                          context.pop<AddressModel>(address);
                        },
                        child: AddressCard(address: address),
                      );
                    }

                    return AddressCard(address: address);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
