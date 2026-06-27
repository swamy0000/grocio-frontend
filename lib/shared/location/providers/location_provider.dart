import 'package:flutter/material.dart';

import '../models/location_state.dart';
import '../services/location_permission_service.dart';
import '../services/location_service.dart';

class LocationProvider
    extends ChangeNotifier {
  LocationProvider({
    required LocationService
        locationService,
    required LocationPermissionService
        permissionService,
  })  : _locationService =
            locationService,
        _permissionService =
            permissionService;

  final LocationService
      _locationService;

  final LocationPermissionService
      _permissionService;

  LocationState _state =
      const LocationState();

  LocationState get state => _state;

  Future<bool> loadLocation({
    bool forceRefresh = false,
  }) async {
    _state = _state.copyWith(
      loading: true,
      error: null,
    );

    notifyListeners();

    final granted =
        await _permissionService
            .ensurePermission();

    if (!granted) {
      _state = _state.copyWith(
        loading: false,
        permissionGranted: false,
        error:
            "Location permission denied",
      );

      notifyListeners();

      return false;
    }

    try {
      final location =
          await _locationService
              .getCurrentLocation(
        forceRefresh: forceRefresh,
      );

      _state = _state.copyWith(
        loading: false,
        permissionGranted: true,
        serviceEnabled: true,
        location: location,
      );

      notifyListeners();

      return true;
    } catch (e) {
      _state = _state.copyWith(
        loading: false,
        error: e.toString(),
      );

      notifyListeners();

      return false;
    }
  }

  void clear() {
    _state =
        const LocationState();

    notifyListeners();
  }
}