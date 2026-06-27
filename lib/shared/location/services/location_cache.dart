import '../models/app_location.dart';

class LocationCache {
  LocationCache._();

  static AppLocation? _location;

  static AppLocation? get current =>
      _location;

  static bool get hasLocation =>
      _location != null;

  static void save(
    AppLocation location,
  ) {
    _location = location;
  }

  static void clear() {
    _location = null;
  }
}