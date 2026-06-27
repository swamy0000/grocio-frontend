import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_result.dart';

import '../models/profile_model.dart';
import '../models/update_profile_request.dart';
import '../models/update_profile_response.dart';

import '../services/profile_service.dart';

class ProfileRepository {
  ProfileRepository({
    ProfileService? profileService,
  }) : _profileService =
           profileService ??
           ProfileService();

  final ProfileService _profileService;

  //----------------------------------------------------------
  // Get Profile
  //----------------------------------------------------------

  Future<ApiResult<ProfileModel>> getProfile(
    int userId,
  ) async {
    try {
      final response =
          await _profileService.getProfile(
        userId,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(
        e.message,
        statusCode: e.statusCode,
      );
    } catch (_) {
      return const Failure(
        "Unable to load profile.",
      );
    }
  }

  //----------------------------------------------------------
  // Update Profile
  //----------------------------------------------------------

  Future<ApiResult<UpdateProfileResponse>>
  updateProfile({
    required int userId,
    required UpdateProfileRequest request,
  }) async {
    try {
      final response =
          await _profileService.updateProfile(
        userId: userId,
        request: request,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(
        e.message,
        statusCode: e.statusCode,
      );
    } catch (_) {
      return const Failure(
        "Unable to update profile.",
      );
    }
  }
}