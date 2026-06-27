import 'package:geocoding/geocoding.dart';

import '../models/address_result.dart';
import '../models/place_search_result.dart';
import '../models/route_result.dart';
import 'map_provider.dart';

class OsmMapProvider
    implements MapProvider {

  @override
  Future<AddressResult?> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {

    final places =
        await placemarkFromCoordinates(
      latitude,
      longitude,
    );

    if (places.isEmpty) {
      return null;
    }

    final p = places.first;

    return AddressResult(
      formattedAddress: [
        p.name,
        p.street,
        p.subLocality,
        p.locality,
      ].where(
        (e) =>
            e != null &&
            e.isNotEmpty,
      ).join(", "),
      city: p.locality ?? "",
      state:
          p.administrativeArea ?? "",
      pincode:
          p.postalCode ?? "",
      country:
          p.country ?? "",
      latitude: latitude,
      longitude: longitude,
    );
  }

  @override
  Future<List<PlaceSearchResult>> search(
    String query,
  ) async {
    return [];
  }

  @override
  Future<RouteResult?> getRoute({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) async {
    return null;
  }
}