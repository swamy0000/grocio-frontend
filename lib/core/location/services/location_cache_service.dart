import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/map_result.dart';

class LocationCacheService {
  const LocationCacheService();

  static const _cacheKey =
      "cached_location";

  //----------------------------------------------------------
  // Save
  //----------------------------------------------------------

  Future<void> save(
    MapResult location,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      _cacheKey,
      jsonEncode({
        "latitude": location.latitude,
        "longitude": location.longitude,
        "formattedAddress":
            location.formattedAddress,
        "city": location.city,
        "state": location.state,
        "pincode": location.pincode,
        "placeId": location.placeId,
      }),
    );
  }

  //----------------------------------------------------------
  // Read
  //----------------------------------------------------------

  Future<MapResult?> read() async {
    final prefs =
        await SharedPreferences.getInstance();

    final json =
        prefs.getString(_cacheKey);

    if (json == null) {
      return null;
    }

    final map =
        jsonDecode(json)
            as Map<String, dynamic>;

    return MapResult(
      latitude:
          (map["latitude"] as num).toDouble(),
      longitude:
          (map["longitude"] as num).toDouble(),
      formattedAddress:
          map["formattedAddress"] ?? "",
      city: map["city"] ?? "",
      state: map["state"] ?? "",
      pincode: map["pincode"] ?? "",
      placeId: map["placeId"],
    );
  }

  //----------------------------------------------------------
  // Clear
  //----------------------------------------------------------

  Future<void> clear() async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove(_cacheKey);
  }
}