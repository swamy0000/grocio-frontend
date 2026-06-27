import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:grocio/core/location/services/osm_map_service.dart';

import '../models/map_result.dart';

class GeocodingService {
  GeocodingService({OsmMapService? osmMapService})
    : _osmMapService = osmMapService ?? OsmMapService();

  final OsmMapService _osmMapService;

  Future<MapResult> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {
    if (kIsWeb) {
      return _osmMapService.reverseGeocode(
        latitude: latitude,
        longitude: longitude,
      );
    }

    final places = await placemarkFromCoordinates(latitude, longitude);

    if (places.isEmpty) {
      throw Exception("No address found");
    }

    final place = places.first;

    final address = [
      place.name,
      place.subLocality,
      place.locality,
      place.administrativeArea,
      place.postalCode,
    ].where((e) => e != null && e.isNotEmpty).join(", ");

    return MapResult(
      latitude: latitude,
      longitude: longitude,
      formattedAddress: address,
      city: place.locality ?? "",
      state: place.administrativeArea ?? "",
      pincode: place.postalCode ?? "",
    );
  }
}
