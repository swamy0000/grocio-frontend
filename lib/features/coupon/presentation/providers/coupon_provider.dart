import 'package:flutter/material.dart';

import '../../../../core/network/api_result.dart';

import '../../../auth/data/repository/auth_repository.dart';

import '../../data/models/active_coupon.dart';
import '../../data/models/coupon_model.dart';
import '../../data/models/coupon_validate_request.dart';
import '../../data/models/coupon_validate_response.dart';

import '../../data/repository/coupon_repository.dart';

class CouponProvider extends ChangeNotifier {
  CouponProvider({
    required CouponRepository repository,
    required AuthRepository authRepository,
  }) : _repository = repository,
       _authRepository = authRepository;

  final CouponRepository _repository;

  final AuthRepository _authRepository;

  //----------------------------------------------------------
  // State
  //----------------------------------------------------------

  bool _loading = false;

  bool get isLoading => _loading;

  bool _validating = false;

  bool get isValidating => _validating;

  String? _error;

  String? get error => _error;

  //----------------------------------------------------------
  // Data
  //----------------------------------------------------------

  List<CouponModel> _coupons = [];

  List<CouponModel> get coupons => _coupons;

  CouponValidateResponse? _appliedCoupon;

  CouponValidateResponse? get appliedCoupon => _appliedCoupon;

  CouponValidateResponse? _bestCoupon;

  CouponValidateResponse? get bestCoupon => _bestCoupon;

  ActiveCoupon? _activeCoupon;

  ActiveCoupon? get activeCoupon => _activeCoupon;

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  Future<int> _userId() async {
    final id = await _authRepository.getUserId();

    if (id == null) {
      throw Exception("User not logged in");
    }

    return id;
  }

  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void _setValidating(bool value) {
    _validating = value;
    notifyListeners();
  }

  void _setError(String? value) {
    _error = value;
    notifyListeners();
  }

  //----------------------------------------------------------
  // Available Coupons
  //----------------------------------------------------------

  Future<void> loadCoupons({required double cartTotal}) async {
    _setLoading(true);

    _error = null;

    final result = await _repository.getAvailableCoupons(
      userId: await _userId(),
      cartTotal: cartTotal,
    );

    _setLoading(false);

    if (result is Failure<List<CouponModel>>) {
      _setError(result.message);
      return;
    }

    _coupons = (result as Success<List<CouponModel>>).data;

    notifyListeners();
  }

  //----------------------------------------------------------
  // Best Coupon
  //----------------------------------------------------------

  Future<void> loadBestCoupon({required double cartTotal}) async {
    final result = await _repository.getBestCoupon(
      userId: await _userId(),
      cartTotal: cartTotal,
    );

    if (result is Success<CouponValidateResponse>) {
      _bestCoupon = result.data;
      notifyListeners();
    }
  }

  //----------------------------------------------------------
  // Active Coupon
  //----------------------------------------------------------

  Future<void> loadActiveCoupon({double? cartTotal}) async {
    final result = await _repository.getActiveCoupon(userId: await _userId());

    if (result is! Success<ActiveCoupon>) {
      _activeCoupon = null;
      _appliedCoupon = null;
      notifyListeners();
      return;
    }

    _activeCoupon = result.data;

    //----------------------------------------------------------
    // Restore Applied Coupon
    //----------------------------------------------------------

    final code = _activeCoupon?.couponCode;

    if (cartTotal != null && code != null && code.isNotEmpty) {
      await validateCoupon(code: code, cartTotal: cartTotal);
    }
    notifyListeners();
  }
  //----------------------------------------------------------
  // Validate Coupon
  //----------------------------------------------------------

  Future<bool> validateCoupon({
    required String code,
    required double cartTotal,
  }) async {
    _setValidating(true);

    _error = null;

    final request = CouponValidateRequest(
      userId: await _userId(),
      code: code,
      cartTotal: cartTotal,
    );

    final result = await _repository.validateCoupon(request);

    _setValidating(false);

    if (result is Failure<CouponValidateResponse>) {
      _setError(result.message);
      return false;
    }

    final response = (result as Success<CouponValidateResponse>).data;

    if (!response.success) {
      _setError(response.message);
      return false;
    }

    _appliedCoupon = response;

    notifyListeners();

    return true;
  }

  //----------------------------------------------------------
  // Save Coupon
  //----------------------------------------------------------

  Future<bool> saveCoupon() async {
    if (_appliedCoupon == null) {
      return false;
    }

    final result = await _repository.saveCoupon(
      userId: await _userId(),
      couponCode: _appliedCoupon!.couponCode,
    );

    if (result is Failure<void>) {
      _setError(result.message);
      return false;
    }

    await loadActiveCoupon();

    return true;
  }

  //----------------------------------------------------------
  // Remove Coupon
  //----------------------------------------------------------

  Future<void> removeCoupon() async {
    final result = await _repository.removeCoupon(userId: await _userId());

    if (result is Failure<void>) {
      _setError(result.message);
      return;
    }

    _activeCoupon = null;

    _appliedCoupon = null;

    notifyListeners();
  }

  //----------------------------------------------------------
  // Clear
  //----------------------------------------------------------

  void clear() {
    _coupons = [];

    _activeCoupon = null;

    _appliedCoupon = null;

    _bestCoupon = null;

    _error = null;

    notifyListeners();
  }
}
