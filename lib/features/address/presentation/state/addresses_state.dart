import '../../../../core/enums/view_state.dart';
import '../../data/models/address_model.dart';

import 'address_action.dart';

class AddressesState {
  const AddressesState({
    this.state = ViewState.idle,
    this.action = AddressAction.none,
    this.addresses = const [],
    this.selectedAddress,
    this.processingAddressId,
    this.errorMessage,
  });

  final ViewState state;

  final AddressAction action;

  final List<AddressModel> addresses;

  final AddressModel? selectedAddress;

  final int? processingAddressId;

  final String? errorMessage;

  bool get isLoading => state == ViewState.loading;

  bool get hasAddresses => addresses.isNotEmpty;

  bool get isBusy => action != AddressAction.none;

  bool get isRefreshing => action == AddressAction.refreshing;

  bool get isAdding => action == AddressAction.adding;

  bool get isUpdating => action == AddressAction.updating;

  bool get isDeleting => action == AddressAction.deleting;

  bool get isSettingDefault => action == AddressAction.settingDefault;

  AddressesState copyWith({
    ViewState? state,
    AddressAction? action,
    List<AddressModel>? addresses,
    AddressModel? selectedAddress,
    int? processingAddressId,
    String? errorMessage,
  }) {
    return AddressesState(
      state: state ?? this.state,
      action: action ?? this.action,
      addresses: addresses ?? this.addresses,
      selectedAddress: selectedAddress ?? this.selectedAddress,
      processingAddressId: processingAddressId ?? this.processingAddressId,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
