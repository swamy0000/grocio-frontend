import 'dart:async';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapControllerX {
  MapControllerX({
    MapController? controller,
  }) : _controller = controller ?? MapController();

  final MapController _controller;

  MapController get controller => _controller;

  //----------------------------------------------------------
  // Debounce
  //----------------------------------------------------------

  Timer? _debounce;

  //----------------------------------------------------------
  // Camera Listener
  //----------------------------------------------------------

  StreamSubscription<MapEvent>? _subscription;

  //----------------------------------------------------------
  // Current Zoom
  //----------------------------------------------------------

  double get zoom =>
      _controller.camera.zoom;

  //----------------------------------------------------------
  // Current Center
  //----------------------------------------------------------

  LatLng get center =>
      _controller.camera.center;

  //----------------------------------------------------------
  // Move Camera
  //----------------------------------------------------------

  void moveCamera({
    required double latitude,
    required double longitude,
    double? zoom,
  }) {
    _controller.move(
      LatLng(
        latitude,
        longitude,
      ),
      zoom ?? this.zoom,
    );
  }

  //----------------------------------------------------------
  // Animate Camera
  //----------------------------------------------------------

  /// flutter_map doesn't provide built-in camera animation.
  /// For now this performs a normal move.
  /// Later we can integrate flutter_map_animations
  /// without changing any screen code.

  void animateCamera({
    required double latitude,
    required double longitude,
    double? zoom,
  }) {
    moveCamera(
      latitude: latitude,
      longitude: longitude,
      zoom: zoom,
    );
  }

  //----------------------------------------------------------
  // Listen Camera Idle
  //----------------------------------------------------------

  void listenCameraIdle({
    required Duration debounce,
    required Future<void> Function(
      LatLng center,
    )
    onIdle,
  }) {
    _subscription?.cancel();

    _subscription =
        _controller.mapEventStream.listen(
      (event) {
        if (event is! MapEventMoveEnd) {
          return;
        }

        _debounce?.cancel();

        _debounce = Timer(
          debounce,
          () async {
            await onIdle(
              _controller.camera.center,
            );
          },
        );
      },
    );
  }

  //----------------------------------------------------------
  // Dispose
  //----------------------------------------------------------

  void dispose() {
    _debounce?.cancel();

    _subscription?.cancel();
  }
}