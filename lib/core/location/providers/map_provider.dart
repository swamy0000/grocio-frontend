import 'package:flutter/material.dart';

import '../../enums/view_state.dart';
import '../../network/api_result.dart';

import '../models/map_result.dart';
import '../models/search_location.dart';

import '../repository/location_repository.dart';

class MapProvider extends ChangeNotifier {
  MapProvider({required LocationRepository repository})
    : _repository = repository;

  final LocationRepository _repository;

  ViewState _state = ViewState.idle;

  ViewState get state => _state;

  bool get isLoading => _state == ViewState.loading;

  MapResult? _selectedLocation;

  List<SearchLocation> _searchResults = [];

  String? _errorMessage;

  MapResult? get selectedLocation => _selectedLocation;

  List<SearchLocation> get searchResults => _searchResults;

  String? get errorMessage => _errorMessage;

  //----------------------------------------------------------
  // State
  //----------------------------------------------------------

  void _setLoading() {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _setSuccess() {
    _state = ViewState.success;
    notifyListeners();
  }

  void _setError(String message) {
    _state = ViewState.error;
    _errorMessage = message;
    notifyListeners();
  }

  //----------------------------------------------------------
  // Current Location
  //----------------------------------------------------------

  Future<void> loadCurrentLocation() async {
    _setLoading();

    final result = await _repository.currentLocation();

    if (result is Failure<MapResult>) {
      _setError(result.message);
      return;
    }

    _selectedLocation = (result as Success<MapResult>).data;

    _setSuccess();
  }

  //----------------------------------------------------------
  // Reverse Geocode
  //----------------------------------------------------------

  Future<void> updateLocation({
    required double latitude,
    required double longitude,
  }) async {
    final result = await _repository.reverseGeocode(
      latitude: latitude,
      longitude: longitude,
    );

    if (result is Success<MapResult>) {
      _selectedLocation = result.data;
      _errorMessage = null;
      notifyListeners();
      return;
    }

    if (result is Failure<MapResult>) {
      _errorMessage = result.message;
      notifyListeners();
    }
  }
  //----------------------------------------------------------
  // Search
  //----------------------------------------------------------

  Future<void> search(String query) async {
    final value = query.trim();

    if (value.isEmpty) {
      _searchResults = [];
      _errorMessage = null;
      notifyListeners();
      return;
    }

    _state = ViewState.loading;
    notifyListeners();

    final result = await _repository.search(value);

    if (result is Success<List<SearchLocation>>) {
      _state = ViewState.success;
      _searchResults = result.data;
      _errorMessage = null;
      notifyListeners();
      return;
    }

    if (result is Failure<List<SearchLocation>>) {
      _state = ViewState.error;
      _errorMessage = result.message;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await loadCurrentLocation();
  }

  Future<void> loadCachedLocation() async {
    final cached = await _repository.cachedLocation();

    if (cached == null) {
      return;
    }

    _selectedLocation = cached;

    notifyListeners();
  }

  void clearLocation() {
    _selectedLocation = null;

    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void clearSearch() {
    _searchResults = [];
    notifyListeners();
  }

  //----------------------------------------------------------
  // Select Search Result
  //----------------------------------------------------------

  Future<void> selectSearchResult(SearchLocation location) async {
    await updateLocation(
      latitude: location.latitude,
      longitude: location.longitude,
    );
  }
}
