import 'models/address_result.dart';
import 'models/place_search_result.dart';
import 'models/route_result.dart';
import 'providers/map_provider.dart';

class MapEngine {
  const MapEngine({
    required MapProvider provider,
  }) : _provider = provider;

  final MapProvider _provider;

  Future<AddressResult?> reverseGeocode({
    required double latitude,
    required double longitude,
  }) {
    return _provider.reverseGeocode(
      latitude: latitude,
      longitude: longitude,
    );
  }

  Future<List<PlaceSearchResult>> search(
    String query,
  ) {
    return _provider.search(query);
  }

  Future<RouteResult?> getRoute({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    return _provider.getRoute(
      startLat: startLat,
      startLng: startLng,
      endLat: endLat,
      endLng: endLng,
    );
  }
}