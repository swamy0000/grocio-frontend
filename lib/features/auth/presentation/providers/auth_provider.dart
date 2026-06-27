import 'package:flutter/foundation.dart';

import 'package:grocio/core/enums/view_state.dart';
import 'package:grocio/core/network/api_result.dart';

import '../../data/repository/auth_repository.dart';
import '../state/auth_state.dart';

import '../../data/models/check_phone_response.dart';
import '../../data/models/login_response.dart';
import '../../data/models/register_response.dart';
import '../../data/models/update_pin_response.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({required AuthRepository repository}) : _repository = repository;

  final AuthRepository _repository;

  AuthState _state = const AuthState();

  AuthState get state => _state;

  bool get isLoading => _state.state == ViewState.loading;

  bool get isAuthenticated => _state.isLoggedIn;

  String? get errorMessage => _state.errorMessage;
  String? get token => _state.token;

  int? get userId => _state.userId;

  String? get userName => _state.userName;

  // ==========================================================
  // PRIVATE
  // ==========================================================

  void _setState(AuthState state) {
    _state = state;
    notifyListeners();
  }

  void _setLoading() {
    _setState(_state.copyWith(state: ViewState.loading, errorMessage: null));
  }

  void _setSuccess({
    bool? isLoggedIn,
    String? token,
    int? userId,
    String? userName,
  }) {
    _setState(
      _state.copyWith(
        state: ViewState.success,
        isLoggedIn: isLoggedIn,
        token: token,
        userId: userId,
        userName: userName,
        errorMessage: null,
      ),
    );
  }

  void _setError(String message) {
    _setState(_state.copyWith(state: ViewState.error, errorMessage: message));
  }

  // ==========================================================
  // RESTORE SESSION
  // ==========================================================

  Future<void> restoreSession() async {
    _setLoading();

    final loggedIn = await _repository.isLoggedIn();

    if (!loggedIn) {
      _setState(
        _state.copyWith(
          state: ViewState.idle,
          isLoggedIn: false,
          token: null,
          userId: null,
          userName: null,
          errorMessage: null,
        ),
      );
      return;
    }

    final token = await _repository.getToken();
    final userId = await _repository.getUserId();
    final userName = await _repository.getUserName();

    _setSuccess(
      isLoggedIn: true,
      token: token,
      userId: userId,
      userName: userName,
    );
  }

  // ==========================================================
  // CHECK PHONE
  // ==========================================================

  Future<CheckPhoneResponse?> checkPhone(String phone) async {
    _setLoading();

    final result = await _repository.checkPhone(phone);

    switch (result) {
      case Success<CheckPhoneResponse>():
        _setSuccess();
        return result.data;

      case Failure<CheckPhoneResponse>():
        _setError(result.message);
        return null;
    }
  }

  // ==========================================================
  // LOGIN
  // ==========================================================

  Future<LoginResponse?> login({
    required String phone,
    required String pin,
  }) async {
    _setLoading();

    final result = await _repository.login(phoneNumber: phone, pin: pin);

    switch (result) {
      case Success<LoginResponse>():
        final data = result.data;

        _setSuccess(
          isLoggedIn: true,
          token: data.token,
          userId: data.userId,
          userName: data.name,
        );

        return data;

      case Failure<LoginResponse>():
        _setError(result.message);
        return null;
    }
  }

  // ==========================================================
  // REGISTER
  // ==========================================================

  Future<RegisterResponse?> register({
    required String name,
    required String phone,
    required String pin,
    String? email,
  }) async {
    _setLoading();

    final result = await _repository.register(
      name: name,
      phoneNumber: phone,
      pin: pin,
      email: email,
    );

    switch (result) {
      case Success<RegisterResponse>():
        _setSuccess();
        return result.data;

      case Failure<RegisterResponse>():
        _setError(result.message);
        return null;
    }
  }

  // ==========================================================
  // UPDATE PIN
  // ==========================================================

  Future<UpdatePinResponse?> updatePin({
    required String phone,
    required String pin,
  }) async {
    _setLoading();

    final result = await _repository.updatePin(phoneNumber: phone, pin: pin);

    switch (result) {
      case Success<UpdatePinResponse>():
        _setSuccess();
        return result.data;

      case Failure<UpdatePinResponse>():
        _setError(result.message);
        return null;
    }
  }

  // ==========================================================
  // LOGOUT
  // ==========================================================

  Future<void> logout() async {
    await _repository.logout();

    _setState(const AuthState());
  }
}
