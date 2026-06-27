import 'package:flutter/material.dart';
import 'package:grocio/core/location/services/location_cache_service.dart';
import 'package:grocio/core/location/services/osm_map_service.dart';

import '../../network/api_result.dart';

import '../models/map_result.dart';
import '../models/search_location.dart';

import '../services/geocoding_service.dart';
import '../services/location_permission_service.dart';
import '../services/location_service.dart';

class LocationRepository {
  LocationRepository({
    LocationService? locationService,
    LocationPermissionService? permissionService,
    GeocodingService? geocodingService,
    OsmMapService? osmMapService,
    LocationCacheService? cacheService,
  }) : _locationService = locationService ?? const LocationService(),
       _permissionService =
           permissionService ?? const LocationPermissionService(),
       _geocodingService = geocodingService ?? GeocodingService(),
       _osmMapService = osmMapService ?? OsmMapService(),
       _cacheService = cacheService ?? const LocationCacheService();

  final LocationService _locationService;

  final LocationPermissionService _permissionService;

  final GeocodingService _geocodingService;

  final OsmMapService _osmMapService;

  final LocationCacheService _cacheService;

  //----------------------------------------------------------
  // Current Location
  //----------------------------------------------------------

  Future<ApiResult<MapResult>> currentLocation() async {
    try {
      final enabled = await _permissionService.isLocationEnabled();

      if (!enabled) {
        return const Failure("Location service is disabled.");
      }

      final granted = await _permissionService.requestPermission();

      if (!granted) {
        return const Failure("Location permission denied.");
      }

      final position = await _locationService.getCurrentLocation();

      final result = await _geocodingService.reverseGeocode(
        latitude: position.latitude,
        longitude: position.longitude,
      );
      await _cacheService.save(result);
      return Success(result);
    } catch (e, stackTrace) {
      debugPrint("LocationRepository.currentLocation: $e");

      debugPrintStack(stackTrace: stackTrace);

      return Failure(e.toString());
    }
  }

  //----------------------------------------------------------
  // Reverse Geocode
  //----------------------------------------------------------

  Future<ApiResult<MapResult>> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final result = await _geocodingService.reverseGeocode(
        latitude: latitude,
        longitude: longitude,
      );

      return Success(result);
    } catch (_) {
      return const Failure("Unable to fetch address.");
    }
  }

  //----------------------------------------------------------
  // Search
  //----------------------------------------------------------

  Future<ApiResult<List<SearchLocation>>> search(String query) async {
    try {
      final result = await _osmMapService.search(query);

      return Success(result);
    } catch (_) {
      return const Failure("Unable to search location.");
    }
  }

  Future<MapResult?> cachedLocation() {
    return _cacheService.read();
  }
}
