import 'package:flutter/material.dart';

import '../controllers/address_form_controller.dart';
import '../models/address_form_arguments.dart';
import '../widgets/address_form.dart';

class AddEditAddressScreen extends StatefulWidget {
  const AddEditAddressScreen({
    super.key,
    this.arguments = const AddressFormArguments(),
  });

  final AddressFormArguments arguments;

  @override
  State<AddEditAddressScreen> createState() => _AddEditAddressScreenState();
}

class _AddEditAddressScreenState extends State<AddEditAddressScreen> {
  late final AddressFormController form;

  @override
  void initState() {
    super.initState();

    form = AddressFormController();

    if (widget.arguments.isEdit) {
      form.setAddress(widget.arguments.address!);
    }
  }

  @override
  void dispose() {
    form.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.arguments.isEdit ? "Edit Address" : "Add Address"),
      ),

      body: AddressForm(controller: form, arguments: widget.arguments),
    );
  }
}
