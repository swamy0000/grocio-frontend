import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_result.dart';

import '../models/address_action_response.dart';
import '../models/address_model.dart';
import '../models/address_request.dart';

import '../services/addresses_service.dart';

class AddressesRepository {
  AddressesRepository({AddressesService? addressesService})
    : _addressesService = addressesService ?? AddressesService();

  final AddressesService _addressesService;

  //----------------------------------------------------------
  // Get Addresses
  //----------------------------------------------------------

  Future<ApiResult<List<AddressModel>>> getAddresses(int userId) async {
    try {
      final response = await _addressesService.getAddresses(userId);

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Unable to load addresses.");
    }
  }

  //----------------------------------------------------------
  // Add Address
  //----------------------------------------------------------

  Future<ApiResult<AddressActionResponse>> addAddress(
    AddressRequest request,
  ) async {
    try {
      final response = await _addressesService.addAddress(request);

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Unable to save address.");
    }
  }

  //----------------------------------------------------------
  // Update Address
  //----------------------------------------------------------

  Future<ApiResult<AddressActionResponse>> updateAddress({
    required int addressId,
    required AddressRequest request,
  }) async {
    try {
      final response = await _addressesService.updateAddress(
        addressId: addressId,
        request: request,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Unable to update address.");
    }
  }

  //----------------------------------------------------------
  // Delete Address
  //----------------------------------------------------------

  Future<ApiResult<AddressActionResponse>> deleteAddress(int addressId) async {
    try {
      final response = await _addressesService.deleteAddress(addressId);

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Unable to delete address.");
    }
  }

  //----------------------------------------------------------
  // Set Default Address
  //----------------------------------------------------------

  Future<ApiResult<AddressActionResponse>> setDefaultAddress({
    required int userId,
    required int addressId,
  }) async {
    try {
      final response = await _addressesService.setDefaultAddress(
        userId: userId,
        addressId: addressId,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Unable to update default address.");
    }
  }
}
