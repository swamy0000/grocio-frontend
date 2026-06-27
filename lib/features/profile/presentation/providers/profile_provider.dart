import 'package:flutter/material.dart';

import 'package:grocio/core/enums/view_state.dart';
import 'package:grocio/core/network/api_result.dart';

import 'package:grocio/features/auth/data/repository/auth_repository.dart';

import '../../data/models/profile_model.dart';
import '../../data/models/update_profile_request.dart';
import '../../data/models/update_profile_response.dart';

import '../../data/repository/profile_repository.dart';

import '../state/profile_state.dart';

class ProfileProvider extends ChangeNotifier {
  ProfileProvider({
    required ProfileRepository repository,
    required AuthRepository authRepository,
  }) : _repository = repository,
       _authRepository = authRepository;

  final ProfileRepository _repository;

  final AuthRepository _authRepository;

  //----------------------------------------------------------
  // State
  //----------------------------------------------------------

  ProfileState _state = const ProfileState();

  ProfileState get state => _state;

  bool get isLoading => _state.state == ViewState.loading;

  bool get hasData => _state.hasData;

  bool get isUpdating => _state.updating;

  String? get errorMessage => _state.errorMessage;

  ProfileModel? get profile => _state.profile;

  //----------------------------------------------------------
  // Private
  //----------------------------------------------------------

  void _setState(ProfileState value) {
    _state = value;
    notifyListeners();
  }

  Future<int> _getUserId() async {
    final userId = await _authRepository.getUserId();

    if (userId == null) {
      throw Exception("User not logged in.");
    }

    return userId;
  }

  //----------------------------------------------------------
  // Load Profile
  //----------------------------------------------------------

  Future<void> loadProfile() async {
    _setState(
      _state.copyWith(
        state: ViewState.loading,
        errorMessage: null,
      ),
    );

    try {
      final userId = await _getUserId();

      final result = await _repository.getProfile(
        userId,
      );

      if (result is Success<ProfileModel>) {
        _setState(
          _state.copyWith(
            state: ViewState.success,
            profile: result.data,
            errorMessage: null,
          ),
        );

        return;
      }

      if (result is Failure<ProfileModel>) {
        _setState(
          _state.copyWith(
            state: ViewState.error,
            errorMessage: result.message,
          ),
        );
      }
    } catch (e) {
      _setState(
        _state.copyWith(
          state: ViewState.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  //----------------------------------------------------------
  // Refresh
  //----------------------------------------------------------

  Future<void> refresh() async {
    await loadProfile();
  }

  //----------------------------------------------------------
  // Update Profile
  //----------------------------------------------------------

  Future<bool> updateProfile({
    required String name,
    required String phoneNumber,
  }) async {
    if (_state.profile == null) {
      return false;
    }

    _setState(
      _state.copyWith(
        updating: true,
      ),
    );

    try {
      final userId = await _getUserId();

      final result =
          await _repository.updateProfile(
        userId: userId,
        request: UpdateProfileRequest(
          name: name,
          phoneNumber: phoneNumber,
        ),
      );

      if (result
          is Success<UpdateProfileResponse>) {
        _setState(
          _state.copyWith(
            profile: result.data.profile,
            updating: false,
          ),
        );

        return true;
      }

      if (result
          is Failure<UpdateProfileResponse>) {
        _setState(
          _state.copyWith(
            updating: false,
            errorMessage: result.message,
          ),
        );
      }

      return false;
    } catch (e) {
      _setState(
        _state.copyWith(
          updating: false,
          errorMessage: e.toString(),
        ),
      );

      return false;
    }
  }

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  String get greeting {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good Morning";
    }

    if (hour < 17) {
      return "Good Afternoon";
    }

    return "Good Evening";
  }

  String get userName =>
      profile?.name ?? "";

  String get phone =>
      profile?.phoneNumber ?? "";

  String get email =>
      profile?.email ?? "";

  double get walletBalance =>
      profile?.walletBalance ?? 0;

  int get streak =>
      profile?.streakCount ?? 0;
}