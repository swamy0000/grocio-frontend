import '../models/address_result.dart';
import '../models/place_search_result.dart';
import '../models/route_result.dart';

abstract class MapProvider {
  Future<AddressResult?> reverseGeocode({
    required double latitude,
    required double longitude,
  });

  Future<List<PlaceSearchResult>> search(
    String query,
  );

  Future<RouteResult?> getRoute({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  });
}