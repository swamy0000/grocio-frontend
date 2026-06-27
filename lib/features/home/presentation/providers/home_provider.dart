import 'package:flutter/foundation.dart';
import 'package:grocio/core/enums/view_state.dart';
import 'package:grocio/core/network/api_result.dart';
import 'package:grocio/features/address/data/models/address_model.dart';
import 'package:grocio/features/address/data/repository/addresses_repository.dart';
import 'package:grocio/features/auth/data/repository/auth_repository.dart';
import 'package:grocio/features/home/data/models/home_header_model.dart';

import '../../data/models/home_response.dart';
import '../../data/repository/home_repository.dart';
import '../state/home_state.dart';

class HomeProvider extends ChangeNotifier {
  HomeProvider({
    required HomeRepository repository,
    required AuthRepository authRepository,
    required AddressesRepository addressRepository,
  }) : _repository = repository,
       _authRepository = authRepository,
       _addressRepository = addressRepository;

  final HomeRepository _repository;
  final AuthRepository _authRepository;
  final AddressesRepository _addressRepository;

  HomeState _state = const HomeState();

  HomeState get state => _state;

  bool get isLoading => _state.state == ViewState.loading;

  bool get hasData =>
      _state.banners.isNotEmpty ||
      _state.categories.isNotEmpty ||
      _state.sections.isNotEmpty;

  String? get errorMessage => _state.errorMessage;

  // ==========================================================
  // PRIVATE
  // ==========================================================

  void _setState(HomeState value) {
    _state = value;
    notifyListeners();
  }

  void _setLoading() {
    _setState(_state.copyWith(state: ViewState.loading, errorMessage: null));
  }

  void _setSuccess(HomeResponse response) {
    _setState(
      _state.copyWith(
        state: ViewState.success,
        banners: response.banners,
        categories: response.categories,
        sections: response.sections,
        errorMessage: null,
      ),
    );
  }

  void _setError(String message) {
    _setState(_state.copyWith(state: ViewState.error, errorMessage: message));
  }

  Future<int> getUserId() async {
    return _getUserId();
  }

  Future<int> _getUserId() async {
    final userId = await _authRepository.getUserId();

    if (userId == null) {
      throw Exception("User not logged in.");
    }

    return userId;
  }
  // ==========================================================
  // LOAD HOME
  // ==========================================================

  Future<void> loadHome() async {
    _setLoading();

    try {
      final userId = await _authRepository.getUserId();

      if (userId == null) {
        _setError("User not logged in.");
        return;
      }

      final userName = await _authRepository.getUserName() ?? "Guest";

      final results = await Future.wait([
        _repository.getHome(),
        _addressRepository.getAddresses(userId),
      ]);

      final homeResult = results[0] as ApiResult<HomeResponse>;

      final addressResult = results[1] as ApiResult<List<AddressModel>>;

      if (homeResult is Failure<HomeResponse>) {
        _setError(homeResult.message);
        return;
      }

      final home = (homeResult as Success<HomeResponse>).data;

      // -------------------------
      // Address
      // -------------------------

      if (addressResult is Failure<List<AddressModel>>) {
        _setError(addressResult.message);
        return;
      }

      final addresses = (addressResult as Success<List<AddressModel>>).data;

      AddressModel? defaultAddress;

      try {
        defaultAddress = addresses.firstWhere((e) => e.isDefault);
      } catch (_) {
        if (addresses.isNotEmpty) {
          defaultAddress = addresses.first;
        }
      }

      final header = HomeHeaderModel(
        userName: userName,
        deliveryTime: "10 mins",
        addressTitle: defaultAddress?.title ?? "Select Address",
        addressSubtitle: defaultAddress?.landmark?.isNotEmpty == true
            ? defaultAddress!.landmark
            : defaultAddress?.formattedAddress ?? "",
        notificationCount: 0,
        profileImage: null,
      );

      _setState(
        _state.copyWith(
          state: ViewState.success,

          header: header,

          banners: home.banners,

          categories: home.categories,

          sections: home.sections,

          errorMessage: null,
        ),
      );
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> loadHome1() async {
    _setLoading();

    final result = await _repository.getHome();

    switch (result) {
      case Success<HomeResponse>():
        _setSuccess(result.data);

      case Failure<HomeResponse>():
        _setError(result.message);
    }
  }

  // ==========================================================
  // REFRESH
  // ==========================================================

  Future<void> refresh() async {
    await loadHome();
  }

  // ==========================================================
  // CLEAR
  // ==========================================================

  void clear() {
    _setState(const HomeState());
  }
}
