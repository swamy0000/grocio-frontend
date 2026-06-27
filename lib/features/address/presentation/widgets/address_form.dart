import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';

import '../../../../core/location/models/map_result.dart';
import '../../../../core/location/models/search_location.dart';
import '../../../../core/location/providers/map_provider.dart';

import '../../../../core/theme/app_spacing.dart';

import '../../data/models/address_request.dart';

import '../controllers/address_form_controller.dart';
import '../models/address_form_arguments.dart';
import '../providers/addresses_provider.dart';
import '../widgets/address_title_selector.dart';

class AddressForm extends StatefulWidget {
  const AddressForm({
    super.key,
    required this.controller,
    required this.arguments,
  });

  final AddressFormController controller;

  final AddressFormArguments arguments;

  @override
  State<AddressForm> createState() => _AddressFormState();
}

class _AddressFormState extends State<AddressForm> {
  AddressFormController get controller => widget.controller;

  @override
  Widget build(BuildContext context) {
    return Consumer<AddressesProvider>(
      builder: (_, provider, __) {
        return Form(
          key: controller.formKey,

          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),

            children: [
              //--------------------------------------------------
              // CURRENT LOCATION
              //--------------------------------------------------
              Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.my_location)),

                  title: const Text("Use Current Location"),

                  subtitle: const Text(
                    "Detect your current location automatically",
                  ),

                  trailing: const Icon(Icons.chevron_right),

                  onTap: () async {
                    final MapResult? result = await context.push<MapResult>(
                      AppRoutes.mapPicker,
                    );

                    if (!mounted || result == null) {
                      return;
                    }

                    controller.setLocation(
                      address: result.formattedAddress,
                      city: result.city,
                      state: result.state,
                      pincode: result.pincode,
                      latitude: result.latitude,
                      longitude: result.longitude,
                      placeId: result.placeId,
                    );

                    setState(() {});
                  },
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              //--------------------------------------------------
              // SEARCH ADDRESS
              //--------------------------------------------------
              Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.search)),

                  title: const Text("Search Address"),

                  subtitle: const Text("Search using OpenStreetMap"),

                  trailing: const Icon(Icons.chevron_right),

                  onTap: () async {
                    final SearchLocation? result = await context
                        .push<SearchLocation>(AppRoutes.locationSearch);

                    if (!mounted || result == null) {
                      return;
                    }

                    final mapProvider = context.read<MapProvider>();

                    await mapProvider.selectSearchResult(result);

                    final selected = mapProvider.selectedLocation;

                    if (selected == null) {
                      return;
                    }

                    controller.setLocation(
                      address: selected.formattedAddress,
                      city: selected.city,
                      state: selected.state,
                      pincode: selected.pincode,
                      latitude: selected.latitude,
                      longitude: selected.longitude,
                      placeId: selected.placeId,
                    );

                    setState(() {});
                  },
                ),
              ),

              const SizedBox(
                height: AppSpacing.md,
              ), //--------------------------------------------------

              // MAP PICKER
              //--------------------------------------------------
              Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.map_outlined)),

                  title: const Text("Choose on Map"),

                  subtitle: const Text("Move pin to exact location"),

                  trailing: const Icon(Icons.chevron_right),

                  onTap: () async {
                    final MapResult? result = await context.push<MapResult>(
                      AppRoutes.mapPicker,
                    );

                    if (!mounted || result == null) {
                      return;
                    }

                    controller.setLocation(
                      address: result.formattedAddress,
                      city: result.city,
                      state: result.state,
                      pincode: result.pincode,
                      latitude: result.latitude,
                      longitude: result.longitude,
                      placeId: result.placeId,
                    );

                    setState(() {});
                  },
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              //--------------------------------------------------
              // SELECTED ADDRESS
              //--------------------------------------------------
              if (controller.hasAddress)
                Card(
                  color: Theme.of(
                    context,
                  ).colorScheme.primaryContainer.withValues(alpha: .25),

                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Icon(Icons.location_on),

                        const SizedBox(width: AppSpacing.md),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                "Selected Address",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),

                              const SizedBox(height: 6),

                              Text(controller.formattedAddress),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              if (controller.hasAddress) const SizedBox(height: AppSpacing.lg),

              //--------------------------------------------------
              // FLAT / HOUSE
              //--------------------------------------------------
              TextFormField(
                controller: controller.flatController,

                decoration: const InputDecoration(
                  labelText: "Flat / House No",

                  hintText: "Flat 202",

                  prefixIcon: Icon(Icons.home),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Flat / House No";
                  }

                  return null;
                },
              ),

              const SizedBox(height: AppSpacing.md),

              //--------------------------------------------------
              // LANDMARK
              //--------------------------------------------------
              TextFormField(
                controller: controller.landmarkController,

                decoration: const InputDecoration(
                  labelText: "Landmark",

                  hintText: "Near Metro Station",

                  prefixIcon: Icon(Icons.place_outlined),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              //--------------------------------------------------
              // RECEIVER NAME
              //--------------------------------------------------
              TextFormField(
                controller: controller.receiverNameController,

                decoration: const InputDecoration(
                  labelText: "Receiver Name",

                  prefixIcon: Icon(Icons.person),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter receiver name";
                  }

                  return null;
                },
              ),

              const SizedBox(height: AppSpacing.md),

              //--------------------------------------------------
              // PHONE
              //--------------------------------------------------
              TextFormField(
                controller: controller.receiverPhoneController,

                keyboardType: TextInputType.phone,

                decoration: const InputDecoration(
                  labelText: "Receiver Phone",

                  hintText: "9876543210",

                  prefixIcon: Icon(Icons.phone),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              //--------------------------------------------------
              // ADDRESS TYPE
              //--------------------------------------------------
              AddressTitleSelector(
                selected: controller.selectedType,

                onChanged: (value) {
                  setState(() {
                    controller.selectedType = value;
                  });
                },
              ),

              const SizedBox(height: AppSpacing.lg),

              //--------------------------------------------------
              // DEFAULT ADDRESS
              //--------------------------------------------------
              SwitchListTile(
                value: controller.isDefault,

                contentPadding: EdgeInsets.zero,

                title: const Text("Set as default address"),

                onChanged: (value) {
                  setState(() {
                    controller.isDefault = value;
                  });
                },
              ),

              const SizedBox(
                height: AppSpacing.xl,
              ), //--------------------------------------------------

              // SAVE BUTTON
              //--------------------------------------------------
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: provider.isBusy
                      ? null
                      : () async {
                          FocusScope.of(context).unfocus();

                          if (!controller.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please complete all required fields and choose a location.",
                                ),
                              ),
                            );

                            return;
                          }
                          final userId = await provider.getUserId();

                          final request = AddressRequest(
                            userId: userId,
                            title: controller.title,

                            flatNo: controller.flatController.text.trim(),

                            formattedAddress: controller.formattedAddress,

                            city: controller.city,

                            state: controller.state,

                            placeId: controller.placeId,

                            latitude: controller.latitude,

                            longitude: controller.longitude,

                            landmark: controller.landmarkController.text.trim(),

                            receiverName: controller.receiverNameController.text
                                .trim(),

                            receiverPhone: controller
                                .receiverPhoneController
                                .text
                                .trim(),

                            isDefault: controller.isDefault,

                            pincode: controller.pincode,
                          );

                          bool success;

                          if (widget.arguments.isEdit) {
                            success = await provider.updateAddress(
                              addressId: widget.arguments.address!.addressId,

                              request: request,
                            );
                          } else {
                            success = await provider.addAddress(request);
                          }

                          if (!mounted) {
                            return;
                          }

                          if (!success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  provider.errorMessage ??
                                      "Something went wrong.",
                                ),
                              ),
                            );

                            return;
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                widget.arguments.isEdit
                                    ? "Address updated successfully."
                                    : "Address saved successfully.",
                              ),
                            ),
                          );

                          context.pop(true);
                        },

                  child: provider.isBusy
                      ? const SizedBox(
                          width: 22,
                          height: 22,

                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          widget.arguments.isEdit
                              ? "Update Address"
                              : "Save Address",
                        ),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        );
      },
    );
  }
}
