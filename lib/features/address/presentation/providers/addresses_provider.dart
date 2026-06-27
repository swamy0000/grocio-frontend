import 'package:flutter/material.dart';
import 'package:grocio/features/auth/data/repository/auth_repository.dart';

import '../../../../core/enums/view_state.dart';
import '../../../../core/network/api_result.dart';

import '../../data/models/address_action_response.dart';
import '../../data/models/address_model.dart';
import '../../data/models/address_request.dart';
import '../../data/repository/addresses_repository.dart';

import '../state/address_action.dart';
import '../state/addresses_state.dart';

class AddressesProvider extends ChangeNotifier {
  AddressesProvider({
    required AddressesRepository repository,
    required AuthRepository authRepository,
  }) : _repository = repository, 
       _authRepository = authRepository;

  final AddressesRepository _repository;
  final AuthRepository _authRepository;

  AddressesState _state = const AddressesState();

  AddressesState get state => _state;

  List<AddressModel> get addresses => _state.addresses;

  AddressModel? get selectedAddress => _state.selectedAddress;

  AddressModel? get defaultAddress {
    for (final address in _state.addresses) {
      if (address.isDefault) {
        return address;
      }
    }
    return null;
  }

  bool get isLoading => _state.isLoading;

  bool get isBusy => _state.isBusy;

  String? get errorMessage => _state.errorMessage;

  bool isProcessing(int addressId) {
    return _state.processingAddressId == addressId;
  }

  Future<int> getUserId() async {
    return _getUserId();
  }
  //----------------------------------------------------------
  // Private
  //----------------------------------------------------------

  void _setState(AddressesState value) {
    _state = value;
    notifyListeners();
  }

  void _startAction(AddressAction action, {int? addressId}) {
    _setState(
      _state.copyWith(
        action: action,
        processingAddressId: addressId,
        errorMessage: null,
      ),
    );
  }

  void _finishAction() {
    _setState(
      _state.copyWith(action: AddressAction.none, processingAddressId: null),
    );
  }

  //----------------------------------------------------------
  // Load
  //----------------------------------------------------------

  Future<int> _getUserId() async {
    final userId = await _authRepository.getUserId();

    if (userId == null) {
      throw Exception("User not logged in.");
    }

    return userId;
  }

  Future<void> loadAddresses({bool forceRefresh = false}) async {
    if (!forceRefresh && _state.addresses.isNotEmpty) {
      return;
    }

    final userId = await _getUserId();

    _setState(
      _state.copyWith(
        state: ViewState.loading,
        action: AddressAction.loading,
        errorMessage: null,
      ),
    );

    final result = await _repository.getAddresses(userId);

    if (result is Failure<List<AddressModel>>) {
      _setState(
        _state.copyWith(
          state: ViewState.error,
          action: AddressAction.none,
          errorMessage: result.message,
        ),
      );
      return;
    }

    final success = result as Success<List<AddressModel>>;

    AddressModel? selected;

    for (final address in success.data) {
      if (address.isDefault) {
        selected = address;
        break;
      }
    }

    _setState(
      _state.copyWith(
        state: ViewState.success,
        action: AddressAction.none,
        addresses: success.data,
        selectedAddress: selected,
        errorMessage: null,
      ),
    );
  }
  //----------------------------------------------------------
  // Refresh
  //----------------------------------------------------------

  Future<void> refresh() async {
    await loadAddresses(forceRefresh: true);
  }

  //----------------------------------------------------------
  // Select
  //----------------------------------------------------------

  void selectAddress(AddressModel address) {
    _setState(_state.copyWith(selectedAddress: address));
  }

  //----------------------------------------------------------
  // Add
  //----------------------------------------------------------

  Future<bool> addAddress(AddressRequest request) async {
    if (isBusy) return false;

    _startAction(AddressAction.adding);

    final result = await _repository.addAddress(request);

    _finishAction();

    if (result is Failure<AddressActionResponse>) {
      _setState(_state.copyWith(errorMessage: result.message));

      return false;
    }

    await loadAddresses(forceRefresh: true);

    return true;
  }

  //----------------------------------------------------------
  // Update
  //----------------------------------------------------------

  Future<bool> updateAddress({
    required int addressId,
    required AddressRequest request,
  }) async {
    if (isBusy) return false;

    _startAction(AddressAction.updating, addressId: addressId);

    final result = await _repository.updateAddress(
      addressId: addressId,
      request: request,
    );

    _finishAction();

    if (result is Failure<AddressActionResponse>) {
      _setState(_state.copyWith(errorMessage: result.message));

      return false;
    }

    await loadAddresses(forceRefresh: true);

    return true;
  }

  //----------------------------------------------------------
  // Delete
  //----------------------------------------------------------

  Future<bool> deleteAddress(int addressId) async {
    if (isBusy) return false;

    _startAction(AddressAction.deleting, addressId: addressId);

    final result = await _repository.deleteAddress(addressId);

    _finishAction();

    if (result is Failure<AddressActionResponse>) {
      _setState(_state.copyWith(errorMessage: result.message));

      return false;
    }

    final updated = List<AddressModel>.from(_state.addresses)
      ..removeWhere((e) => e.addressId == addressId);

    AddressModel? selected = _state.selectedAddress;

    if (selected?.addressId == addressId) {
      selected = updated
          .where((e) => e.isDefault)
          .cast<AddressModel?>()
          .firstOrNull;
    }

    _setState(_state.copyWith(addresses: updated, selectedAddress: selected));

    return true;
  }

  //----------------------------------------------------------
  // Set Default
  //----------------------------------------------------------
  Future<bool> setDefault(int addressId) async {
    if (isBusy) return false;

    final userId = await _getUserId();

    _startAction(AddressAction.settingDefault, addressId: addressId);

    final result = await _repository.setDefaultAddress(
      userId: userId,
      addressId: addressId,
    );

    _finishAction();

    if (result is Failure<AddressActionResponse>) {
      _setState(_state.copyWith(errorMessage: result.message));

      return false;
    }

    final updated = _state.addresses
        .map((e) => e.copyWith(isDefault: e.addressId == addressId))
        .toList();

    _setState(
      _state.copyWith(
        addresses: updated,
        selectedAddress: updated.firstWhere((e) => e.addressId == addressId),
      ),
    );

    return true;
  }
  //----------------------------------------------------------
  // Clear
  //----------------------------------------------------------

  void clear() {
    _setState(const AddressesState());
  }
}
