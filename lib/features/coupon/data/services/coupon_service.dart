import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/dio_provider.dart';

import '../models/active_coupon.dart';
import '../models/coupon_model.dart';
import '../models/coupon_validate_request.dart';
import '../models/coupon_validate_response.dart';

class CouponService {
  CouponService({
    Dio? dio,
  }) : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  //----------------------------------------------------------
  // Available Coupons
  //----------------------------------------------------------

  Future<List<CouponModel>> getAvailableCoupons({
    required int userId,
    required double cartTotal,
  }) async {
    final response = await _dio.get(
      "${ApiConstants.couponsAvailable}/$userId",
      queryParameters: {
        "cartTotal": cartTotal,
      },
    );

    final data =
        response.data as Map<String, dynamic>;

    final list =
        data["coupons"] as List<dynamic>? ?? [];

    return list
        .map(
          (e) => CouponModel.fromJson(
            e as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  //----------------------------------------------------------
  // Best Coupon
  //----------------------------------------------------------

  Future<CouponValidateResponse> getBestCoupon({
    required int userId,
    required double cartTotal,
  }) async {
    final response = await _dio.get(
      "${ApiConstants.couponsBest}/$userId",
      queryParameters: {
        "cartTotal": cartTotal,
      },
    );

    final json =
        response.data as Map<String, dynamic>;

    return CouponValidateResponse(
      success: json["hasBestCoupon"] ?? false,
      message: "",
      couponCode: json["couponCode"] ?? "",
      discountAmount:
          (json["discountAmount"] as num?)
                  ?.toDouble() ??
              0,
      finalAmount: 0,
    );
  }

  //----------------------------------------------------------
  // Validate Coupon
  //----------------------------------------------------------

  Future<CouponValidateResponse> validateCoupon(
    CouponValidateRequest request,
  ) async {
    final response = await _dio.post(
      ApiConstants.couponValidate,
      data: request.toJson(),
    );

    return CouponValidateResponse.fromJson(
      response.data,
    );
  }

  //----------------------------------------------------------
  // Save Coupon
  //----------------------------------------------------------

  Future<void> saveCoupon({
    required int userId,
    required String couponCode,
  }) async {
    await _dio.post(
      ApiConstants.couponSave,
      data: {
        "userId": userId,
        "couponCode": couponCode,
      },
    );
  }

  //----------------------------------------------------------
  // Remove Coupon
  //----------------------------------------------------------

  Future<void> removeCoupon({
    required int userId,
  }) async {
    await _dio.post(
      "${ApiConstants.couponRemove}/$userId",
    );
  }

  //----------------------------------------------------------
  // Active Coupon
  //----------------------------------------------------------

  Future<ActiveCoupon> getActiveCoupon({
    required int userId,
  }) async {
    final response = await _dio.get(
      "${ApiConstants.couponActive}/$userId",
    );

    return ActiveCoupon.fromJson(
      response.data,
    );
  }

  //----------------------------------------------------------
  // Coupon Details
  //----------------------------------------------------------

  Future<Map<String, dynamic>> getCouponDetails({
    required String couponCode,
  }) async {
    final response = await _dio.get(
      "${ApiConstants.couponDetails}/$couponCode",
    );

    return response.data
        as Map<String, dynamic>;
  }
}