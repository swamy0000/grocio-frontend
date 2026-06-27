import '../models/address_result.dart';
import '../models/place_search_result.dart';
import '../models/route_result.dart';
import 'map_provider.dart';

class GoogleMapProvider
    implements MapProvider {

  @override
  Future<AddressResult?> reverseGeocode({
    required double latitude,
    required double longitude,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<List<PlaceSearchResult>> search(
    String query,
  ) {
    throw UnimplementedError();
  }

  @override
  Future<RouteResult?> getRoute({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    throw UnimplementedError();
  }
}