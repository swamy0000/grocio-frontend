import 'package:geolocator/geolocator.dart';

import '../models/app_location.dart';
import 'location_cache.dart';

class LocationService {
  const LocationService();

  Future<AppLocation> getCurrentLocation({
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh &&
        LocationCache.hasLocation &&
        !LocationCache.current!.needsRefresh) {
      return LocationCache.current!;
    }

    final position =
        await Geolocator.getCurrentPosition(
      desiredAccuracy:
          LocationAccuracy.best,
    );

    final location = AppLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      accuracy: position.accuracy,
      timestamp: DateTime.now(),
    );

    LocationCache.save(location);

    return location;
  }

  Stream<Position> locationStream() {
    return Geolocator.getPositionStream(
      locationSettings:
          const LocationSettings(
        accuracy:
            LocationAccuracy.best,
        distanceFilter: 10,
      ),
    );
  }
}