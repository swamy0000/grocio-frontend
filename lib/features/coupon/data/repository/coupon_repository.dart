import '../../../../core/network/api_result.dart';

import '../models/active_coupon.dart';
import '../models/coupon_model.dart';
import '../models/coupon_validate_request.dart';
import '../models/coupon_validate_response.dart';

import '../services/coupon_service.dart';

class CouponRepository {
  CouponRepository({
    CouponService? service,
  }) : _service = service ?? CouponService();

  final CouponService _service;

  //----------------------------------------------------------
  // Available Coupons
  //----------------------------------------------------------

  Future<ApiResult<List<CouponModel>>> getAvailableCoupons({
    required int userId,
    required double cartTotal,
  }) async {
    try {
      final coupons = await _service.getAvailableCoupons(
        userId: userId,
        cartTotal: cartTotal,
      );

      return Success(coupons);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Best Coupon
  //----------------------------------------------------------

  Future<ApiResult<CouponValidateResponse>> getBestCoupon({
    required int userId,
    required double cartTotal,
  }) async {
    try {
      final coupon = await _service.getBestCoupon(
        userId: userId,
        cartTotal: cartTotal,
      );

      return Success(coupon);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Validate Coupon
  //----------------------------------------------------------

  Future<ApiResult<CouponValidateResponse>> validateCoupon(
    CouponValidateRequest request,
  ) async {
    try {
      final response =
          await _service.validateCoupon(
        request,
      );

      return Success(response);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Save Coupon
  //----------------------------------------------------------

  Future<ApiResult<void>> saveCoupon({
    required int userId,
    required String couponCode,
  }) async {
    try {
      await _service.saveCoupon(
        userId: userId,
        couponCode: couponCode,
      );

      return const Success(null);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Remove Coupon
  //----------------------------------------------------------

  Future<ApiResult<void>> removeCoupon({
    required int userId,
  }) async {
    try {
      await _service.removeCoupon(
        userId: userId,
      );

      return const Success(null);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Active Coupon
  //----------------------------------------------------------

  Future<ApiResult<ActiveCoupon>> getActiveCoupon({
    required int userId,
  }) async {
    try {
      final coupon =
          await _service.getActiveCoupon(
        userId: userId,
      );

      return Success(coupon);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Coupon Details
  //----------------------------------------------------------

  Future<ApiResult<Map<String, dynamic>>> getCouponDetails({
    required String couponCode,
  }) async {
    try {
      final details =
          await _service.getCouponDetails(
        couponCode: couponCode,
      );

      return Success(details);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }
}