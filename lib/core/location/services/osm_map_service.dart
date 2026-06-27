import 'package:dio/dio.dart';
import 'package:grocio/core/location/models/map_result.dart';

import '../models/search_location.dart';

class OsmMapService {
  OsmMapService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: "https://nominatim.openstreetmap.org",
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 30),
              headers: const {"Accept": "application/json"},
            ),
          );

  final Dio _dio;

  static const _searchEndpoint = "/search";
  static const _reverseEndpoint = "/reverse";

  Future<List<SearchLocation>> search(String query) async {
    try {
      final response = await _dio.get(
        _searchEndpoint,
        queryParameters: {
          'q': query,
          'format': 'jsonv2',
          'limit': 10,
          'addressdetails': 1,

          // India only
          'countrycodes': 'in',

          // Better ranking
          'dedupe': 1,

          // Response language
          'accept-language': 'en',
        },
      );

      final List<dynamic> data = response.data as List<dynamic>;

      data.sort(
        (a, b) => ((b["importance"] ?? 0) as num).compareTo(
          (a["importance"] ?? 0) as num,
        ),
      );

      return data.map((json) {
        final address = json["address"] as Map<String, dynamic>?;

        return SearchLocation(
          title:
              address?["road"] ??
              address?["suburb"] ??
              address?["town"] ??
              address?["city"] ??
              address?["village"] ??
              json["display_name"],

          subtitle: json["display_name"],

          latitude: double.parse(json["lat"]),

          longitude: double.parse(json["lon"]),
        );
      }).toList();
    } on DioException catch (e) {
      throw Exception(e.message ?? "Unable to search location.");
    }
  }

  //----------------------------------------------------------
  // Reverse Geocode
  //----------------------------------------------------------

  Future<MapResult> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final response = await _dio.get(
        _reverseEndpoint,
        queryParameters: {
          "lat": latitude,
          "lon": longitude,
          "format": "jsonv2",
          "addressdetails": 1,
          "accept-language": "en",
        },
      );

      final json = response.data as Map<String, dynamic>;

      final address = json["address"] as Map<String, dynamic>? ?? {};

      return MapResult(
        latitude: latitude,
        longitude: longitude,
        formattedAddress: json["display_name"]?.toString() ?? "",

        city:
            address["city"] ??
            address["town"] ??
            address["village"] ??
            address["municipality"] ??
            "",

        state: address["state"] ?? "",

        pincode: address["postcode"] ?? "",

        placeId: json["place_id"]?.toString(),
      );
    } on DioException catch (e) {
      throw Exception(e.message ?? "Unable to reverse geocode.");
    }
  }
}
