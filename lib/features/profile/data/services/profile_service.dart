import 'package:dio/dio.dart';

import '../../../../core/api/api_endpoints.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_provider.dart';

import '../models/profile_model.dart';
import '../models/update_profile_request.dart';
import '../models/update_profile_response.dart';

class ProfileService {
  ProfileService({
    Dio? dio,
  }) : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  //----------------------------------------------------------
  // Get Profile
  //----------------------------------------------------------

  Future<ProfileModel> getProfile(
    int userId,
  ) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.userProfile(
          userId.toString(),
        ),
      );

      return ProfileModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Update Profile
  //----------------------------------------------------------

  Future<UpdateProfileResponse> updateProfile({
    required int userId,
    required UpdateProfileRequest request,
  }) async {
    try {
      final response = await _dio.put(
        ApiEndpoints.updateUserProfile(
          userId.toString(),
        ),
        data: request.toJson(),
      );

      return UpdateProfileResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Exception Handler
  //----------------------------------------------------------

  ApiException _handleException(
    DioException exception,
  ) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          message: "Connection timeout.",
        );

      case DioExceptionType.sendTimeout:
        return const ApiException(
          message: "Request timeout.",
        );

      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: "Server timeout.",
        );

      case DioExceptionType.connectionError:
        return const ApiException(
          message: "No internet connection.",
        );

      case DioExceptionType.badResponse:
        return ApiException(
          message: _extractMessage(
            exception.response?.data,
          ),
          statusCode:
              exception.response?.statusCode,
        );

      case DioExceptionType.cancel:
        return const ApiException(
          message: "Request cancelled.",
        );

      default:
        return ApiException(
          message:
              exception.message ??
              "Unexpected error.",
        );
    }
  }

  String _extractMessage(dynamic data) {
    if (data == null) {
      return "Unknown server error.";
    }

    if (data is Map<String, dynamic>) {
      if (data["message"] != null) {
        return data["message"].toString();
      }

      if (data["error"] != null) {
        return data["error"].toString();
      }
    }

    return "Something went wrong.";
  }
}