import 'package:geolocator/geolocator.dart';

class LocationPermissionService {
  const LocationPermissionService();

  Future<bool> requestPermission() async {
    var permission =
        await Geolocator.checkPermission();

    if (permission ==
        LocationPermission.denied) {
      permission =
          await Geolocator.requestPermission();
    }

    return permission ==
            LocationPermission.always ||
        permission ==
            LocationPermission.whileInUse;
  }

  Future<bool> isLocationEnabled() {
    return Geolocator
        .isLocationServiceEnabled();
  }
}