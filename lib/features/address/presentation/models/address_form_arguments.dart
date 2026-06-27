import '../../data/models/address_model.dart';

class AddressFormArguments {
  const AddressFormArguments({
    this.address,
    this.returnSelection = false,
  });

  final AddressModel? address;

  /// If true, returns selected address back to previous screen.
  final bool returnSelection;

  bool get isEdit => address != null;
}