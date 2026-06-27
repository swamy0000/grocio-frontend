import 'package:grocio/features/auth/data/services/auth_service.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/storage/secure_storage_service.dart';

import '../models/check_phone_request.dart';
import '../models/check_phone_response.dart';

import '../models/login_request.dart';
import '../models/login_response.dart';

import '../models/register_request.dart';
import '../models/register_response.dart';

import '../models/update_pin_request.dart';
import '../models/update_pin_response.dart';

class AuthRepository {
  AuthRepository({AuthService? authService, SecureStorageService? storage})
    : _authService = authService ?? AuthService(),
      _storage = storage ?? SecureStorageService.instance;

  final AuthService _authService;
  final SecureStorageService _storage;

  // ==========================================================
  // CHECK PHONE
  // ==========================================================

  Future<ApiResult<CheckPhoneResponse>> checkPhone(String phoneNumber) async {
    try {
      final response = await _authService.checkPhone(
        CheckPhoneRequest(phoneNumber: phoneNumber),
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Unable to verify phone number.");
    }
  }

  // ==========================================================
  // REGISTER
  // ==========================================================

  Future<ApiResult<RegisterResponse>> register({
    required String name,
    required String phoneNumber,
    required String pin,
    String? email,
  }) async {
    try {
      final response = await _authService.register(
        RegisterRequest(
          name: name,
          phoneNumber: phoneNumber,
          pin: pin,
          email: email,
        ),
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Registration failed.");
    }
  }

  // ==========================================================
  // LOGIN
  // ==========================================================

  Future<ApiResult<LoginResponse>> login({
    required String phoneNumber,
    required String pin,
  }) async {
    try {
      final response = await _authService.login(
        LoginRequest(phoneNumber: phoneNumber, pin: pin),
      );

      if (response.success) {
        await _storage.saveToken(response.token);

        await _storage.saveUserId(response.userId);

        await _storage.saveUserName(response.name);
      }

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Login failed.");
    }
  }

  // ==========================================================
  // UPDATE PIN
  // ==========================================================

  Future<ApiResult<UpdatePinResponse>> updatePin({
    required String phoneNumber,
    required String pin,
  }) async {
    try {
      final response = await _authService.updatePin(
        UpdatePinRequest(phoneNumber: phoneNumber, pin: pin),
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure("Unable to update PIN.");
    }
  }

  // ==========================================================
  // SESSION
  // ==========================================================

  Future<bool> isLoggedIn() async {
    return await _storage.hasToken();
  }

  Future<String?> getToken() async {
    return await _storage.getToken();
  }

  Future<int?> getUserId() async {
    return await _storage.getUserId();
  }

  Future<String?> getUserName() async {
    return await _storage.getUserName();
  }

  Future<String?> getPhoneNumber() async {
    return await _storage.getPhoneNumber();
  }

  Future<String?> getEmail() async {
    return await _storage.getEmail();
  }

  // ==========================================================
  // LOGOUT
  // ==========================================================

  Future<void> logout() async {
    await _storage.clear();
  }
}
