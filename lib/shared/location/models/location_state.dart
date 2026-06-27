import 'app_location.dart';

class LocationState {
  const LocationState({
    this.location,
    this.loading = false,
    this.permissionGranted = false,
    this.serviceEnabled = false,
    this.error,
  });

  final AppLocation? location;
  final bool loading;
  final bool permissionGranted;
  final bool serviceEnabled;
  final String? error;

  bool get hasLocation => location != null;

  LocationState copyWith({
    AppLocation? location,
    bool? loading,
    bool? permissionGranted,
    bool? serviceEnabled,
    String? error,
  }) {
    return LocationState(
      location: location ?? this.location,
      loading: loading ?? this.loading,
      permissionGranted:
          permissionGranted ??
              this.permissionGranted,
      serviceEnabled:
          serviceEnabled ??
              this.serviceEnabled,
      error: error,
    );
  }
}